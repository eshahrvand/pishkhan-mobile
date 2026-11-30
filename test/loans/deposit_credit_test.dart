import 'dart:async';

import 'package:avp_ui/avp_ui.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:pishkhan_mobile/core/di/injection_container.dart';
import 'package:pishkhan_mobile/core/enums/request_status.dart';
import 'package:pishkhan_mobile/core/flow/service_registry.dart';
import 'package:pishkhan_mobile/core/requests/submitted_request_store.dart';
import 'package:pishkhan_mobile/core/result/result.dart';
import 'package:pishkhan_mobile/core/router/app_router.dart';
import 'package:pishkhan_mobile/core/router/app_routes.dart';
import 'package:pishkhan_mobile/core/router/router_session.dart';
import 'package:pishkhan_mobile/features/loans/data/repositories/mock_deposit_credit_repository.dart';
import 'package:pishkhan_mobile/features/loans/domain/entities/deposit_credit.dart';
import 'package:pishkhan_mobile/features/loans/domain/repositories/deposit_credit_repository.dart';
import 'package:pishkhan_mobile/features/loans/presentation/deposit_credit/cubit/deposit_credit_cubit.dart';
import 'package:pishkhan_mobile/features/loans/presentation/deposit_credit/screens/deposit_credit_screen.dart';
import 'package:pishkhan_mobile/features/loans/presentation/deposit_credit/widgets/deposit_credit_card.dart';
import 'package:pishkhan_mobile/features/loans/presentation/deposit_credit/widgets/deposit_credit_sources_sheet.dart';
import 'package:pishkhan_mobile/features/loans/presentation/shared/widgets/loan_service_result_sheet.dart';
import 'package:pishkhan_mobile/features/requests/data/repositories/mock_request_reports_repository.dart';
import 'package:pishkhan_mobile/features/requests/domain/entities/request_report.dart';
import 'package:pishkhan_mobile/features/requests/presentation/reports/screens/request_reports_screen.dart';
import 'package:pishkhan_mobile/generated/l10n.dart';

import 'loan_preview_support.dart';

class CreditRepository extends MockDepositCreditRepository {
  CreditRepository(super.requests) : super(delay: Duration.zero);
  bool loseResponse = false;
  bool failCatalog = false;
  bool empty = false;
  Completer<void>? pending;
  final inputs = <DepositCreditRequest>[];
  @override
  Future<Result<DepositCreditCatalog>> fetchCatalog() async {
    if (failCatalog) throw StateError('offline');
    if (empty) {
      return Success(
        DepositCreditCatalog(deposits: [], consentVersion: 'demo-credit-v1'),
      );
    }
    return await super.fetchCatalog();
  }

  @override
  Future<Result<DepositCreditReceipt>> submit(
    DepositCreditRequest request,
  ) async {
    inputs.add(request);
    await pending?.future;
    final result = await super.submit(request);
    if (loseResponse) {
      loseResponse = false;
      throw StateError('response lost');
    }
    return result;
  }
}

Future<void> installCredit(CreditRepository repository) async {
  configureDependencies();
  await getIt.unregister<DepositCreditRepository>();
  getIt.registerSingleton<DepositCreditRepository>(repository);
  await getIt.unregister<SubmittedRequestStore>();
  getIt.registerSingleton<SubmittedRequestStore>(repository.requests);
}

void main() {
  setUpAll(() async {
    await loadLoanFonts();
    await S.load(const Locale('fa'));
  });
  tearDown(() => getIt.reset());
  Future<DepositCreditCubit> ready(CreditRepository repository) async {
    await installCredit(repository);
    final cubit = DepositCreditCubit();
    addTearDown(cubit.close);
    await cubit.fetchDeposits();
    return cubit;
  }

  test('destination excluded; select all, partial sliders, deselection and Back preserve amounts', () async {
    final cubit = await ready(CreditRepository(SubmittedRequestStore()));
    expect(cubit.state.canContinue, isFalse);
    final destination = cubit.state.catalog!.deposits.first;
    cubit.selectDestination(destination);
    expect(cubit.state.sourceDeposits, isNot(contains(destination)));
    cubit.continueStep();
    expect(cubit.state.canContinue, isFalse);
    cubit.toggleSource(cubit.state.sourceDeposits.first);
    expect(cubit.state.totalRial, 2000000000);
    cubit.updateSourceAmount(cubit.state.allocations.single.deposit, 0);
    expect(cubit.state.totalRial, 1000000);
    cubit.toggleAllSources(true);
    expect(cubit.state.totalRial, 5000000000);
    expect(cubit.state.allSourcesSelected, isTrue);
    cubit.updateSourceAmount(cubit.state.allocations.first.deposit, .5);
    expect(cubit.state.allSourcesSelected, isFalse);
    final previous = cubit.state.allocations;
    cubit.continueStep();
    expect(cubit.state.step, DepositCreditStep.review);
    expect(cubit.state.canSubmit, isFalse);
    cubit.updateDescription('مدیریت سپرده‌های شخصی');
    cubit.updateTermsAcceptance(true);
    expect(cubit.state.canSubmit, isTrue);
    cubit.requestBack();
    expect(cubit.state.allocations, previous);
    cubit.requestBack();
    cubit.continueStep();
    expect(cubit.state.allocations, previous);
    cubit.toggleAllSources(false);
    expect(cubit.state.canContinue, isFalse);
    expect(cubit.state.totalRial, 0);
  });

  test('lost response retries one request and one report; cancellation frees sources', () async {
    final journal = SubmittedRequestStore();
    final repository = CreditRepository(journal)..loseResponse = true;
    final cubit = await ready(repository);
    cubit.selectDestination(cubit.state.catalog!.deposits.first);
    cubit.continueStep();
    cubit.toggleAllSources(true);
    cubit.continueStep();
    cubit.updateTermsAcceptance(true);
    expect(cubit.state.description, isEmpty);
    expect(cubit.state.canSubmit, isTrue);
    await cubit.submitRequest();
    expect(cubit.state.submissionStatus, RequestStatus.failure);
    final failure = cubit.state.failure;
    await cubit.submitRequest();
    expect(repository.inputs.first, repository.inputs.last);
    expect(cubit.state.receipt!.trackingId, journal.records.single.trackingId);
    expect(cubit.state.failure, failure);
    expect(cubit.state.canSubmit, isFalse);
    final reportsRepository = MockRequestReportsRepository(
      submittedRequests: journal,
    );
    final reports =
        (await reportsRepository.fetchReports()
                as Success<RequestReportCatalog>)
            .data;
    expect(reports.reports.first.type, ReportRequestType.depositCredit);
    await reportsRepository.cancelRequest(
      trackingId: cubit.state.receipt!.trackingId,
      idempotencyKey: 'cancel-credit',
    );
    expect(journal.records.single.isCancelled, isTrue);
    cubit.consumeInteraction();
    cubit.applyReceiptResult(DepositCreditReceiptAction.reports);
    expect(cubit.state.effect, DepositCreditEffect.reports);
  });

  test('repository rejects self, excessive, duplicate, changed identity and pending requests', () async {
    final repository = CreditRepository(SubmittedRequestStore());
    final catalog =
        (await repository.fetchCatalog() as Success<DepositCreditCatalog>).data;
    final destination = catalog.deposits.first;
    final allocation = calculateDepositCreditAllocation(
      catalog.deposits[1],
      1,
      catalog,
    );
    DepositCreditRequest request(
      List<DepositCreditAllocation> items,
      String key,
    ) => DepositCreditRequest(
      destination: destination,
      allocations: items,
      description: '',
      consentVersion: catalog.consentVersion,
      idempotencyKey: key,
    );
    expect(
      await repository.submit(
        request([
          calculateDepositCreditAllocation(destination, 1, catalog),
        ], 'self'),
      ),
      isA<Err<DepositCreditReceipt>>(),
    );
    expect(
      await repository.submit(request([allocation, allocation], 'duplicate')),
      isA<Err<DepositCreditReceipt>>(),
    );
    expect(
      await repository.submit(
        request([
          DepositCreditAllocation(
            deposit: allocation.deposit,
            amountRial: allocation.deposit.creditRial + 1,
            position: 1,
          ),
        ], 'excess'),
      ),
      isA<Err<DepositCreditReceipt>>(),
    );
    final outcomes = await Future.wait([
      repository.submit(request([allocation], 'one')),
      repository.submit(request([allocation], 'two')),
    ]);
    expect(outcomes.whereType<Success<DepositCreditReceipt>>(), hasLength(1));
    expect(
      await repository.submit(
        request([
          calculateDepositCreditAllocation(catalog.deposits.last, 1, catalog),
        ], 'one'),
      ),
      isA<Err<DepositCreditReceipt>>(),
    );
  });

  test('catalog exception retry, unavailable terms and cancelled exit retain state', () async {
    final repository = CreditRepository(SubmittedRequestStore())
      ..failCatalog = true;
    final cubit = await ready(repository);
    expect(cubit.state.catalogStatus, RequestStatus.failure);
    repository.failCatalog = false;
    await cubit.fetchDeposits();
    expect(cubit.state.catalogStatus, RequestStatus.success);
    cubit.requestTerms();
    expect(cubit.state.effect, DepositCreditEffect.termsUnavailable);
    cubit.consumeInteraction();
    cubit.selectDestination(cubit.state.catalog!.deposits.first);
    cubit.requestBack();
    expect(cubit.state.effect, DepositCreditEffect.confirmExit);
    cubit.consumeInteraction();
    cubit.applyExitConfirmation(false);
    expect(cubit.state.destination, isNotNull);
    expect(cubit.state.effect, isNull);
  });

  Future<GoRouter> mount(
    WidgetTester tester,
    CreditRepository repository, {
    Size size = const Size(375, 812),
    double scale = 1,
  }) async {
    tester.view.physicalSize = size;
    tester.view.devicePixelRatio = 1;
    tester.view.padding = const FakeViewPadding(top: 24, bottom: 40);
    tester.view.viewPadding = const FakeViewPadding(top: 24, bottom: 40);
    addTearDown(tester.view.reset);
    await installCredit(repository);
    final session = RouterSession(true);
    final router = createAppRouter(
      session: session,
      initialLocation: AppRoutes.home,
      homeBuilder: (context) => Scaffold(
        body: AppButton(
          label: 'credit-entry',
          onPressed: () =>
              ServiceRegistry.openCardService(context, 'loan-consolidate'),
        ),
      ),
    );
    addTearDown(router.dispose);
    addTearDown(session.dispose);
    await tester.pumpWidget(
      RepaintBoundary(
        key: loanPreviewKey,
        child: MaterialApp.router(
          routerConfig: router,
          theme: AppTheme.light(),
          locale: const Locale('fa'),
          debugShowCheckedModeBanner: false,
          supportedLocales: S.delegate.supportedLocales,
          localizationsDelegates: const [
            S.delegate,
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
          ],
          builder: (context, child) => MediaQuery(
            data: MediaQuery.of(context)
                .copyWith(textScaler: TextScaler.linear(scale)),
            child: child!,
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.text('credit-entry'));
    await tester.pumpAndSettle();
    return router;
  }

  Future<void> tapText(WidgetTester tester, String text) async {
    final target = find.text(text).last;
    if (target.hitTestable().evaluate().isEmpty) {
      await tester.ensureVisible(target);
    }
    await tester.tap(target);
    await tester.pumpAndSettle();
  }

  testWidgets(
    'all nine design states and source sheet retain submitted selection',
    (tester) async {
      final journal = SubmittedRequestStore();
      final repository = CreditRepository(journal);
      await mount(tester, repository);
      expect(find.byType(DepositCreditScreen), findsOneWidget);
      await captureLoan(tester, 'deposit-credit-01-destination');
      await tester.tap(find.byType(DepositCreditCard).first);
      await tester.pumpAndSettle();
      await captureLoan(tester, 'deposit-credit-02-selected');
      await tapText(tester, S.current.depositCreditNext);
      await captureLoan(tester, 'deposit-credit-03-sources');
      await tester.tap(find.byType(DepositCreditCard).first);
      await tester.pumpAndSettle();
      await captureLoan(tester, 'deposit-credit-04-partial');
      await tester.tap(find.byType(AppToggle));
      await tester.pumpAndSettle();
      tester.view.physicalSize = const Size(375, 946);
      await tester.pumpAndSettle();
      await captureLoan(tester, 'deposit-credit-05-all');
      tester.view.physicalSize = const Size(375, 812);
      await tester.pumpAndSettle();
      await tapText(tester, S.current.depositCreditContinue);
      await captureLoan(tester, 'deposit-credit-06-review');
      await tapText(tester, S.current.depositCreditSourceDetails);
      expect(find.byType(DepositCreditSourcesSheet), findsOneWidget);
      await captureLoan(tester, 'deposit-credit-07-source-details');
      await tester.binding.handlePopRoute();
      await tester.pumpAndSettle();
      await tester.enterText(find.byType(TextField), 'مدیریت سپرده‌های شخصی');
      await tester.pumpAndSettle();
      FocusManager.instance.primaryFocus?.unfocus();
      await tester.pumpAndSettle();
      await tester.tap(find.byType(AppCheckbox));
      await tester.pumpAndSettle();
      await captureLoan(tester, 'deposit-credit-08-consent');
      await tapText(tester, S.current.loanCorrectionSubmit);
      expect(find.byType(LoanServiceResultSheet), findsOneWidget);
      await captureLoan(tester, 'deposit-credit-09-success');
      expect(journal.records, hasLength(1));
      expect(repository.inputs.single.allocations, hasLength(2));
      await tapText(tester, S.current.depositCreditReports);
      expect(find.byType(RequestReportsScreen), findsOneWidget);
      expect(
        getIt<SubmittedRequestStore>().records.single,
        journal.records.single,
      );
      expect(tester.takeException(), isNull);
      await tester.pumpWidget(const SizedBox.shrink());
    },
  );

  testWidgets(
    'submission blocks Back and duplicate taps; compact layout and keyboard remain usable',
    (tester) async {
      final repository = CreditRepository(SubmittedRequestStore())
        ..pending = Completer<void>();
      await mount(tester, repository, size: const Size(320, 640), scale: 1.3);
      await tester.tap(find.byType(DepositCreditCard).first);
      await tester.pumpAndSettle();
      await tapText(tester, S.current.depositCreditNext);
      await tester.tap(find.byType(AppToggle));
      await tester.pumpAndSettle();
      await tapText(tester, S.current.depositCreditContinue);
      tester.view.viewInsets = const FakeViewPadding(bottom: 240);
      await tester.pumpAndSettle();
      await tester.ensureVisible(find.byType(TextField));
      await tester.enterText(find.byType(TextField), 'تجمیع اعتبار');
      await tester.pumpAndSettle();
      tester.view.resetViewInsets();
      FocusManager.instance.primaryFocus?.unfocus();
      await tester.pumpAndSettle();
      await tester.tap(find.byType(AppCheckbox));
      await tester.pumpAndSettle();
      await tester.tap(find.text(S.current.loanCorrectionSubmit));
      await tester.pump();
      await tester.binding.handlePopRoute();
      await tester.pump();
      expect(find.byType(DepositCreditScreen), findsOneWidget);
      final submitButton = find.byWidgetPredicate(
        (widget) =>
            widget is AppButton &&
            widget.label == S.current.loanCorrectionSubmit,
      );
      final button = tester.widget<AppButton>(submitButton);
      expect(button.isLoading, isTrue);
      await tester.tap(submitButton, warnIfMissed: false);
      await tester.pump();
      expect(repository.inputs, hasLength(1));
      repository.pending!.complete();
      await tester.pumpAndSettle();
      expect(find.byType(LoanServiceResultSheet), findsOneWidget);
      expect(tester.takeException(), isNull);
      await tester.pumpWidget(const SizedBox.shrink());
    },
  );
}
