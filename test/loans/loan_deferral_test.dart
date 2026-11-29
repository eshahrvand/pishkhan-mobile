import 'dart:async';

import 'package:avp_ui/avp_ui.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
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
import 'package:pishkhan_mobile/features/loans/data/repositories/mock_loan_deferral_repository.dart';
import 'package:pishkhan_mobile/features/loans/domain/entities/loan_deferral.dart';
import 'package:pishkhan_mobile/features/loans/domain/repositories/loan_deferral_repository.dart';
import 'package:pishkhan_mobile/features/loans/presentation/deferral/cubit/loan_deferral_cubit.dart';
import 'package:pishkhan_mobile/features/loans/presentation/deferral/widgets/loan_deferral_card.dart';
import 'package:pishkhan_mobile/features/loans/presentation/deferral/widgets/loan_deferral_confirmation_sheet.dart';
import 'package:pishkhan_mobile/features/loans/presentation/deferral/widgets/loan_deferral_receipt_sheet.dart';
import 'package:pishkhan_mobile/features/requests/data/repositories/mock_request_reports_repository.dart';
import 'package:pishkhan_mobile/features/requests/domain/entities/request_report.dart';
import 'package:pishkhan_mobile/generated/l10n.dart';

import 'loan_preview_support.dart';

class DeferralRepository extends MockLoanDeferralRepository {
  DeferralRepository(super.requests, {super.loanCount})
    : super(delay: Duration.zero);
  bool loseResponse = false;
  bool failCatalog = false;
  Completer<void>? pending;
  final inputs = <LoanDeferralRequest>[];
  @override
  Future<Result<LoanDeferralCatalog>> fetchCatalog() {
    if (failCatalog) throw StateError('offline');
    return super.fetchCatalog();
  }

  @override
  Future<Result<LoanDeferralReceipt>> submit(
    LoanDeferralRequest request,
  ) async {
    inputs.add(request);
    await pending?.future;
    final result = await super.submit(request);
    if (loseResponse) {
      loseResponse = false;
      throw StateError('response lost after registration');
    }
    return result;
  }
}

Future<void> install(DeferralRepository repository) async {
  await getIt.reset();
  configureDependencies();
  await getIt.unregister<LoanDeferralRepository>();
  getIt.registerSingleton<LoanDeferralRepository>(repository);
}

void main() {
  setUpAll(() async {
    await loadLoanFonts();
    await S.load(const Locale('fa'));
  });
  tearDown(() => getIt.reset());

  Future<LoanDeferralCubit> ready(
    DeferralRepository repository, {
    String? number,
  }) async {
    await install(repository);
    final cubit = LoanDeferralCubit(initialLoanNumber: number);
    addTearDown(cubit.close);
    await cubit.fetchLoans();
    return cubit;
  }

  test(
    'selection and consent gate submit; details do not change selection',
    () async {
      final cubit = await ready(DeferralRepository(SubmittedRequestStore()));
      cubit.updateTermsAcceptance(true);
      expect(cubit.state.canSubmit, isFalse);
      cubit.selectLoan(cubit.state.catalog!.loans.last);
      expect(cubit.state.canSubmit, isTrue);
      cubit.requestDetails(cubit.state.catalog!.loans.first);
      expect(cubit.state.loan, cubit.state.catalog!.loans.last);
      expect(cubit.state.detailsLoan, cubit.state.catalog!.loans.first);
      cubit.updateTermsAcceptance(false);
      expect(cubit.state.canSubmit, isFalse);
    },
  );

  test('dashboard initial number resolves only eligible loans', () async {
    final cubit = await ready(
      DeferralRepository(SubmittedRequestStore()),
      number: '10-122-12345678-2',
    );
    expect(cubit.state.loan, cubit.state.catalog!.loans.last);
    expect(cubit.state.canSubmit, isFalse);
  });

  test(
    'lost response retry uses identical consent and one registered request',
    () async {
      final journal = SubmittedRequestStore();
      final repository = DeferralRepository(journal)..loseResponse = true;
      final cubit = await ready(repository);
      cubit.selectLoan(cubit.state.catalog!.loans.first);
      cubit.updateTermsAcceptance(true);
      cubit.requestConfirmation();
      await cubit.submitDeferral();
      expect(cubit.state.submissionStatus, RequestStatus.failure);
      expect(cubit.state.message, isNotEmpty);
      final failure = cubit.state.failure;
      cubit.requestConfirmation();
      await cubit.submitDeferral();
      expect(repository.inputs.first, repository.inputs.last);
      expect(journal.records, hasLength(1));
      expect(
        cubit.state.receipt!.trackingId,
        journal.records.single.trackingId,
      );
      expect(cubit.state.canSubmit, isFalse);
      expect(cubit.state.failure, failure);
      cubit.applyConfirmationResult(true);
      expect(cubit.state.effect, LoanDeferralEffect.receipt);
    },
  );

  test(
    'changed loan gets a new request identity; cancellation does not submit',
    () async {
      final repository = DeferralRepository(SubmittedRequestStore());
      final cubit = await ready(repository);
      cubit.selectLoan(cubit.state.catalog!.loans.first);
      cubit.updateTermsAcceptance(true);
      cubit.requestConfirmation();
      final first = cubit.state.confirmedRequest!;
      cubit.consumeInteraction();
      cubit.applyConfirmationResult(false);
      expect(repository.inputs, isEmpty);
      cubit.selectLoan(cubit.state.catalog!.loans.last);
      cubit.requestConfirmation();
      expect(
        cubit.state.confirmedRequest!.idempotencyKey,
        isNot(first.idempotencyKey),
      );
    },
  );

  test(
    'submission appears in reports and cancellation restores eligibility',
    () async {
      final journal = SubmittedRequestStore();
      final cubit = await ready(DeferralRepository(journal));
      cubit.selectLoan(cubit.state.catalog!.loans.first);
      cubit.updateTermsAcceptance(true);
      cubit.requestConfirmation();
      await cubit.submitDeferral();
      final reports = MockRequestReportsRepository(submittedRequests: journal);
      final catalog =
          (await reports.fetchReports() as Success<RequestReportCatalog>).data;
      final report = catalog.reports.firstWhere(
        (r) => r.trackingId == cubit.state.receipt!.trackingId,
      );
      expect(report.type, ReportRequestType.loanDeferral);
      expect(report.status, ReportRequestStatus.awaitingApproval);
      await cubit.fetchLoans();
      expect(cubit.state.catalog!.loans, hasLength(1));
      await reports.cancelRequest(
        trackingId: report.trackingId,
        idempotencyKey: 'cancel-deferral',
      );
      await cubit.fetchLoans();
      expect(cubit.state.catalog!.loans, hasLength(2));
    },
  );

  test('catalog exception is mapped; retry works; unavailable terms have a prepared effect', () async {
    final repository = DeferralRepository(SubmittedRequestStore())
      ..failCatalog = true;
    final cubit = await ready(repository);
    expect(cubit.state.catalogStatus, RequestStatus.failure);
    repository.failCatalog = false;
    await cubit.fetchLoans();
    expect(cubit.state.catalogStatus, RequestStatus.success);
    cubit.requestTerms();
    expect(cubit.state.effect, LoanDeferralEffect.termsUnavailable);
    cubit.consumeInteraction();
    cubit.requestBack();
    expect(cubit.state.effect, LoanDeferralEffect.back);
  });

  test('repository rejects stale consent, reused identities and a second pending request', () async {
    final journal = SubmittedRequestStore();
    final repository = DeferralRepository(journal);
    final catalog =
        (await repository.fetchCatalog() as Success<LoanDeferralCatalog>).data;
    final stale = LoanDeferralRequest(
      loan: catalog.loans.first,
      consentVersion: 'old',
      maximumInstallments: 60,
      idempotencyKey: 'key',
    );
    expect(await repository.submit(stale), isA<Err<LoanDeferralReceipt>>());
    final valid = LoanDeferralRequest(
      loan: catalog.loans.first,
      consentVersion: catalog.consentVersion,
      maximumInstallments: 60,
      idempotencyKey: 'key',
    );
    expect(await repository.submit(valid), isA<Success<LoanDeferralReceipt>>());
    final changed = LoanDeferralRequest(
      loan: catalog.loans.last,
      consentVersion: catalog.consentVersion,
      maximumInstallments: 60,
      idempotencyKey: 'key',
    );
    expect(await repository.submit(changed), isA<Err<LoanDeferralReceipt>>());
    final duplicate = LoanDeferralRequest(
      loan: catalog.loans.first,
      consentVersion: catalog.consentVersion,
      maximumInstallments: 60,
      idempotencyKey: 'other-key',
    );
    expect(await repository.submit(duplicate), isA<Err<LoanDeferralReceipt>>());
    expect(journal.records, hasLength(1));
  });

  Future<GoRouter> mount(
    WidgetTester tester,
    DeferralRepository repository, {
    Size size = const Size(375, 812),
    double scale = 1,
    String? initialLoanNumber,
  }) async {
    tester.view.physicalSize = size;
    tester.view.devicePixelRatio = 1;
    tester.view.padding = const FakeViewPadding(top: 24, bottom: 40);
    tester.view.viewPadding = const FakeViewPadding(top: 24, bottom: 40);
    addTearDown(tester.view.reset);
    await install(repository);
    final session = RouterSession(true);
    final router = createAppRouter(
      session: session,
      initialLocation: AppRoutes.home,
      homeBuilder: (context) => Scaffold(
        body: AppButton(
          label: 'deferral-entry',
          onPressed: () => ServiceRegistry.openCardService(
            context,
            'loan-defer',
            initialLoanNumber: initialLoanNumber,
          ),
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
    await tester.tap(find.text('deferral-entry'));
    await tester.pumpAndSettle();
    return router;
  }

  testWidgets('empty catalog has no selectable loan and disabled submission', (
    tester,
  ) async {
    await mount(
      tester,
      DeferralRepository(SubmittedRequestStore(), loanCount: 0),
    );
    expect(find.text(S.current.loanDeferralEmpty), findsOneWidget);
    expect(find.byType(LoanDeferralCard), findsNothing);
    await tester.tap(find.text(S.current.loanDeferralSubmit));
    await tester.pumpAndSettle();
    expect(find.byType(LoanDeferralConfirmationSheet), findsNothing);
  });

  testWidgets('catalog error can be retried from the screen', (tester) async {
    final repository = DeferralRepository(SubmittedRequestStore())
      ..failCatalog = true;
    await mount(tester, repository);
    expect(find.text(S.current.loanDeferralRetry), findsOneWidget);
    repository.failCatalog = false;
    await tester.tap(find.text(S.current.loanDeferralRetry));
    await tester.pumpAndSettle();
    expect(find.byType(LoanDeferralCard), findsNWidgets(2));
  });

  testWidgets('service loan context preselects the eligible card', (
    tester,
  ) async {
    await mount(
      tester,
      DeferralRepository(SubmittedRequestStore()),
      initialLoanNumber: '10-122-12345678-2',
    );
    final cards = tester
        .widgetList<LoanDeferralCard>(find.byType(LoanDeferralCard))
        .toList();
    expect(cards.first.selected, isFalse);
    expect(cards.last.selected, isTrue);
  });

  testWidgets('single eligible loan renders', (tester) async {
    await mount(
      tester,
      DeferralRepository(SubmittedRequestStore(), loanCount: 1),
    );
    expect(find.byType(LoanDeferralCard), findsOneWidget);
    await captureLoan(tester, 'deferral_single');
    final cubit = tester
        .element(find.byType(LoanDeferralCard))
        .read<LoanDeferralCubit>();
    expect(cubit.state.canSubmit, isFalse);
  });

  testWidgets(
    'multiple, selected, details, consent and receipt match the designed flow',
    (tester) async {
      final repository = DeferralRepository(SubmittedRequestStore());
      final router = await mount(tester, repository);
      expect(find.byType(LoanDeferralCard), findsNWidgets(2));
      await captureLoan(tester, 'deferral_multiple');
      await tester.tap(find.byType(LoanDeferralCard).last);
      await tester.pumpAndSettle();
      await captureLoan(tester, 'deferral_selected');
      await tester.tap(find.text(S.current.loanRequestDetails).first);
      await tester.pumpAndSettle();
      expect(find.text(S.current.loanDeferralDetails), findsOneWidget);
      await captureLoan(tester, 'deferral_details');
      router.pop();
      await tester.pumpAndSettle();
      await tester.tap(find.byType(AppCheckbox));
      await tester.pumpAndSettle();
      await tester.tap(find.text(S.current.loanDeferralSubmit));
      await tester.pumpAndSettle();
      await captureLoan(tester, 'deferral_confirmation');
      expect(repository.inputs, isEmpty);
      await tester.tap(find.text(S.current.loanDeferralConfirm));
      await tester.pumpAndSettle();
      expect(find.byType(LoanDeferralReceiptSheet), findsOneWidget);
      await captureLoan(tester, 'deferral_receipt');
      String? copied;
      tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
        SystemChannels.platform,
        (call) async {
          if (call.method == 'Clipboard.setData') {
            copied = (call.arguments as Map)['text'] as String;
          }
          return null;
        },
      );
      addTearDown(
        () => tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
          SystemChannels.platform,
          null,
        ),
      );
      await tester.tap(find.byTooltip(S.current.loanDeferralCopy));
      await tester.pumpAndSettle();
      expect(copied, repository.requests.records.single.trackingId);
      expect(repository.inputs.single.loan.number, '10-122-12345678-2');
      await tester.tap(find.text(S.current.loanDeferralReports));
      await tester.pumpAndSettle();
      expect(
        router.routeInformationProvider.value.uri.path,
        AppRoutes.requestReports,
      );
    },
  );

  testWidgets(
    'submission blocks back, outside taps and duplicate confirmation',
    (tester) async {
      final repository = DeferralRepository(SubmittedRequestStore())
        ..pending = Completer<void>();
      await mount(tester, repository);
      await tester.tap(find.byType(LoanDeferralCard).first);
      await tester.tap(find.byType(AppCheckbox));
      await tester.pumpAndSettle();
      await tester.tap(find.text(S.current.loanDeferralSubmit));
      await tester.pumpAndSettle();
      final confirmPosition = tester.getCenter(
        find.text(S.current.loanDeferralConfirm),
      );
      await tester.tapAt(confirmPosition);
      await tester.pump();
      await tester.tapAt(confirmPosition);
      await tester.binding.handlePopRoute();
      await tester.tapAt(const Offset(10, 150));
      await tester.pump();
      expect(find.byType(LoanDeferralConfirmationSheet), findsOneWidget);
      expect(repository.inputs, hasLength(1));
      repository.pending!.complete();
      await tester.pumpAndSettle();
      expect(find.byType(LoanDeferralReceiptSheet), findsOneWidget);
    },
  );

  testWidgets('compact enlarged text renders and sheet can be cancelled', (
    tester,
  ) async {
    final repository = DeferralRepository(SubmittedRequestStore());
    await mount(tester, repository, size: const Size(320, 812), scale: 1.5);
    await tester.tap(find.byType(LoanDeferralCard).first);
    await tester.tap(find.byType(AppCheckbox));
    await tester.pumpAndSettle();
    await tester.tap(find.text(S.current.loanDeferralSubmit));
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.text(S.current.loanDeferralCancel));
    await tester.tap(find.text(S.current.loanDeferralCancel));
    await tester.pumpAndSettle();
    expect(find.byType(LoanDeferralConfirmationSheet), findsNothing);
    expect(repository.inputs, isEmpty);
  });
}
