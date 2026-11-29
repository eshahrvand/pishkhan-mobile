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
import 'package:pishkhan_mobile/features/loans/data/repositories/mock_loan_application_repository.dart';
import 'package:pishkhan_mobile/features/loans/data/repositories/mock_loan_correction_repository.dart';
import 'package:pishkhan_mobile/features/loans/domain/entities/loan_application.dart';
import 'package:pishkhan_mobile/features/loans/domain/entities/loan_correction.dart';
import 'package:pishkhan_mobile/features/loans/domain/repositories/loan_application_repository.dart';
import 'package:pishkhan_mobile/features/loans/domain/repositories/loan_correction_repository.dart';
import 'package:pishkhan_mobile/features/loans/presentation/correction/cubit/loan_correction_cubit.dart';
import 'package:pishkhan_mobile/features/loans/presentation/correction/screens/loan_correction_screen.dart';
import 'package:pishkhan_mobile/features/loans/presentation/correction/widgets/loan_correction_card.dart';
import 'package:pishkhan_mobile/features/loans/presentation/shared/widgets/loan_details_sheet.dart';
import 'package:pishkhan_mobile/features/loans/presentation/shared/widgets/loan_service_result_sheet.dart';
import 'package:pishkhan_mobile/features/requests/data/repositories/mock_request_reports_repository.dart';
import 'package:pishkhan_mobile/features/requests/domain/entities/request_report.dart';
import 'package:pishkhan_mobile/generated/l10n.dart';

import 'loan_preview_support.dart';

class CorrectionApplications extends MockLoanApplicationRepository {
  CorrectionApplications() : super(delay: Duration.zero);
  bool active = false;
  bool offline = false;
  @override
  Future<Result<LoanCatalog>> fetchCatalog() async {
    if (offline) throw StateError('loan eligibility unavailable');
    if (!active) return await super.fetchCatalog();
    return Success(
      LoanCatalog(
        deposits: const [],
        latestRecord: LoanRecord(
          id: '10.12345678.3',
          depositNumber: '10.12345678.2',
          amountRial: 500000000,
          createdAt: DateTime.utc(2026, 10, 23),
          status: LoanRecordStatus.awaitingSignature,
        ),
      ),
    );
  }
}

class CorrectionRepository extends MockLoanCorrectionRepository {
  CorrectionRepository(super.requests, super.applications, {super.paymentCount})
    : super(delay: Duration.zero);
  final inputs = <LoanCorrectionRequest>[];
  bool loseResponse = false;
  bool failCatalog = false;
  Completer<void>? pending;
  @override
  Future<Result<LoanCorrectionCatalog>> fetchCatalog() async {
    if (failCatalog) throw StateError('offline');
    return await super.fetchCatalog();
  }

  @override
  Future<Result<LoanCorrectionOutcome>> submit(
    LoanCorrectionRequest request,
  ) async {
    inputs.add(request);
    await pending?.future;
    final result = await super.submit(request);
    if (loseResponse) {
      loseResponse = false;
      throw StateError('response lost after commit');
    }
    return result;
  }
}

Future<void> installCorrection(CorrectionRepository repository) async {
  await getIt.reset();
  configureDependencies();
  await getIt.unregister<LoanApplicationRepository>();
  getIt.registerSingleton<LoanApplicationRepository>(repository.applications);
  await getIt.unregister<LoanCorrectionRepository>();
  getIt.registerSingleton<LoanCorrectionRepository>(repository);
}

void main() {
  setUpAll(() async {
    await loadLoanFonts();
    await S.load(const Locale('fa'));
  });
  tearDown(() => getIt.reset());
  Future<LoanCorrectionCubit> ready(
    CorrectionRepository repository, {
    String? number,
  }) async {
    await installCorrection(repository);
    final cubit = LoanCorrectionCubit(initialLoanNumber: number);
    addTearDown(cubit.close);
    await cubit.fetchPayments();
    return cubit;
  }

  test(
    'multiple documents toggle independently and terms gate submit',
    () async {
      final cubit = await ready(
        CorrectionRepository(SubmittedRequestStore(), CorrectionApplications()),
      );
      cubit.togglePayment(cubit.state.catalog!.payments.first);
      expect(cubit.state.canSubmit, isFalse);
      cubit.updateTermsAcceptance(true);
      cubit.togglePayment(cubit.state.catalog!.payments.last);
      expect(cubit.state.selectedPayments, hasLength(2));
      expect(cubit.state.canSubmit, isTrue);
      cubit.requestDetails(cubit.state.catalog!.payments.first);
      expect(cubit.state.selectedPayments, hasLength(2));
      cubit.togglePayment(cubit.state.catalog!.payments.first);
      expect(
        cubit.state.selectedPayments.single,
        cubit.state.catalog!.payments.last,
      );
      cubit.togglePayment(cubit.state.catalog!.payments.last);
      expect(cubit.state.canSubmit, isFalse);
    },
  );
  test('lost response retries one canonical batch and one report; cancellation restores documents', () async {
    final journal = SubmittedRequestStore();
    final repository = CorrectionRepository(journal, CorrectionApplications())
      ..loseResponse = true;
    final cubit = await ready(repository);
    cubit.togglePayment(cubit.state.catalog!.payments.last);
    cubit.togglePayment(cubit.state.catalog!.payments.first);
    cubit.updateTermsAcceptance(true);
    await cubit.submitCorrections();
    expect(cubit.state.submissionStatus, RequestStatus.failure);
    final failure = cubit.state.failure;
    await cubit.submitCorrections();
    expect(repository.inputs.first, repository.inputs.last);
    expect(
      repository.inputs.last.payments.first,
      cubit.state.catalog!.payments.first,
    );
    expect(journal.records, hasLength(1));
    expect(journal.records.single.itemIds, hasLength(2));
    expect(cubit.state.failure, failure);
    expect(cubit.state.effect, LoanCorrectionEffect.receipt);
    final reports = MockRequestReportsRepository(submittedRequests: journal);
    final catalog =
        (await reports.fetchReports() as Success<RequestReportCatalog>).data;
    final report = catalog.reports.firstWhere(
      (item) => item.trackingId == cubit.state.receipt!.trackingId,
    );
    expect(report.type, ReportRequestType.loanCorrection);
    expect(report.status, ReportRequestStatus.awaitingApproval);
    expect(
      (await repository.fetchCatalog() as Success<LoanCorrectionCatalog>)
          .data
          .payments,
      isEmpty,
    );
    await reports.cancelRequest(
      trackingId: report.trackingId,
      idempotencyKey: 'cancel-correction',
    );
    expect(
      (await repository.fetchCatalog() as Success<LoanCorrectionCatalog>)
          .data
          .payments,
      hasLength(2),
    );
  });
  test(
    'active application blocks commit and preserves selected documents',
    () async {
      final journal = SubmittedRequestStore();
      final applications = CorrectionApplications()..active = true;
      final cubit = await ready(CorrectionRepository(journal, applications));
      cubit.togglePayment(cubit.state.catalog!.payments.first);
      cubit.updateTermsAcceptance(true);
      await cubit.submitCorrections();
      expect(cubit.state.effect, LoanCorrectionEffect.blocked);
      expect(cubit.state.activeRequestNumber, '10.12345678.3');
      expect(journal.records, isEmpty);
      cubit.consumeInteraction();
      cubit.applyBlockedResult(null);
      expect(cubit.state.canSubmit, isTrue);
      expect(cubit.state.selectedPayments, hasLength(1));
      applications.active = false;
      await cubit.submitCorrections();
      expect(cubit.state.effect, LoanCorrectionEffect.receipt);
      expect(journal.records, hasLength(1));
    },
  );
  test('eligibility check failure cannot commit; changed selection gets another key', () async {
    final applications = CorrectionApplications()..offline = true;
    final journal = SubmittedRequestStore();
    final repository = CorrectionRepository(journal, applications);
    final cubit = await ready(repository);
    cubit.togglePayment(cubit.state.catalog!.payments.first);
    cubit.updateTermsAcceptance(true);
    await cubit.submitCorrections();
    expect(cubit.state.submissionStatus, RequestStatus.failure);
    expect(journal.records, isEmpty);
    cubit.togglePayment(cubit.state.catalog!.payments.last);
    applications.offline = false;
    await cubit.submitCorrections();
    expect(
      repository.inputs.first.idempotencyKey,
      isNot(repository.inputs.last.idempotencyKey),
    );
    expect(journal.records, hasLength(1));
  });
  test('repository rejects incomplete, duplicate, stale and already requested documents', () async {
    final repository = CorrectionRepository(
      SubmittedRequestStore(),
      CorrectionApplications(),
    );
    final catalog =
        (await repository.fetchCatalog() as Success<LoanCorrectionCatalog>)
            .data;
    final payment = catalog.payments.first;
    LoanCorrectionRequest request(
      List<CorrectablePayment> payments,
      String key, {
      String? version,
    }) => LoanCorrectionRequest(
      payments: payments,
      consentVersion: version ?? catalog.consentVersion,
      idempotencyKey: key,
    );
    final incomplete = CorrectablePayment(
      id: payment.id,
      loan: payment.loan,
      depositNumber: payment.depositNumber,
      amountRial: payment.amountRial,
      paidAt: payment.paidAt,
      isFullyPaid: false,
      isAdvancePayment: true,
    );
    expect(
      await repository.submit(request([incomplete], 'partial')),
      isA<Err<LoanCorrectionOutcome>>(),
    );
    expect(
      await repository.submit(request([payment, payment], 'duplicate')),
      isA<Err<LoanCorrectionOutcome>>(),
    );
    expect(
      await repository.submit(request([payment], 'stale', version: 'old')),
      isA<Err<LoanCorrectionOutcome>>(),
    );
    expect(
      await repository.submit(request([payment], 'valid')),
      isA<Success<LoanCorrectionOutcome>>(),
    );
    expect(
      await repository.submit(request([catalog.payments.last], 'valid')),
      isA<Err<LoanCorrectionOutcome>>(),
    );
    expect(
      await repository.submit(request([payment], 'other')),
      isA<Err<LoanCorrectionOutcome>>(),
    );
  });
  test(
    'catalog retry and empty state; optional context and terms availability',
    () async {
      final repository = CorrectionRepository(
        SubmittedRequestStore(),
        CorrectionApplications(),
      )..failCatalog = true;
      final cubit = await ready(repository, number: '10-122-12345678-2');
      expect(cubit.state.catalogStatus, RequestStatus.failure);
      repository.failCatalog = false;
      await cubit.fetchPayments();
      expect(
        cubit.state.selectedPayments.single.loan.number,
        '10-122-12345678-2',
      );
      cubit.requestTerms();
      expect(cubit.state.effect, LoanCorrectionEffect.termsUnavailable);
      cubit.consumeInteraction();
      cubit.requestBack();
      expect(cubit.state.effect, LoanCorrectionEffect.confirmExit);
      cubit.consumeInteraction();
      cubit.applyExitConfirmation(false);
      expect(cubit.state.effect, isNull);
    },
  );

  Future<GoRouter> mount(
    WidgetTester tester,
    CorrectionRepository repository, {
    Size size = const Size(375, 812),
    double scale = 1,
    String? number,
  }) async {
    tester.view.physicalSize = size;
    tester.view.devicePixelRatio = 1;
    tester.view.padding = const FakeViewPadding(top: 24, bottom: 40);
    tester.view.viewPadding = const FakeViewPadding(top: 24, bottom: 40);
    addTearDown(tester.view.reset);
    await installCorrection(repository);
    final session = RouterSession(true);
    final router = createAppRouter(
      session: session,
      initialLocation: AppRoutes.home,
      homeBuilder: (context) => Scaffold(
        body: AppButton(
          label: 'correction-entry',
          onPressed: () => ServiceRegistry.openCardService(
            context,
            'loan-correct-installments',
            initialLoanNumber: number,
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
    await tester.tap(find.text('correction-entry'));
    await tester.pumpAndSettle();
    return router;
  }

  testWidgets('empty screen hides footer and uses the authored illustration', (
    tester,
  ) async {
    await mount(
      tester,
      CorrectionRepository(
        SubmittedRequestStore(),
        CorrectionApplications(),
        paymentCount: 0,
      ),
    );
    expect(find.text(S.current.loanCorrectionEmpty), findsOneWidget);
    expect(find.text(S.current.loanCorrectionSubmit), findsNothing);
    await captureLoan(tester, 'correction_empty');
  });
  testWidgets('list, loan details, selection, receipt and report navigation', (
    tester,
  ) async {
    final repository = CorrectionRepository(
      SubmittedRequestStore(),
      CorrectionApplications(),
    );
    final router = await mount(tester, repository);
    await captureLoan(tester, 'correction_list');
    await tester.tap(find.text(S.current.loanRequestDetails).last);
    await tester.pumpAndSettle();
    expect(
      tester
          .widget<LoanDetailsSheet>(find.byType(LoanDetailsSheet))
          .loan
          .number,
      '10-122-12345678-2',
    );
    await captureLoan(tester, 'correction_details');
    router.pop();
    await tester.pumpAndSettle();
    await tester.tap(find.byType(LoanCorrectionCard).last);
    // The terms checkbox is the only one outside a payment card.
    await tester.tap(find.byType(AppCheckbox).last);
    await tester.pumpAndSettle();
    await captureLoan(tester, 'correction_selected');
    await tester.tap(find.text(S.current.loanCorrectionSubmit));
    await tester.pumpAndSettle();
    expect(find.text(S.current.loanCorrectionReceipt), findsOneWidget);
    await captureLoan(tester, 'correction_receipt');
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
    await tester.tap(find.text(S.current.loanDeferralReports));
    await tester.pumpAndSettle();
    expect(
      router.routeInformationProvider.value.uri.path,
      AppRoutes.requestReports,
    );
    expect(find.byType(LoanCorrectionScreen), findsNothing);
  });
  testWidgets('active application result opens the real request flow', (
    tester,
  ) async {
    final repository = CorrectionRepository(
      SubmittedRequestStore(),
      CorrectionApplications()..active = true,
    );
    final router = await mount(tester, repository);
    await tester.tap(find.byType(LoanCorrectionCard).last);
    await tester.tap(find.byType(AppCheckbox).last);
    await tester.pumpAndSettle();
    await tester.tap(find.text(S.current.loanCorrectionSubmit));
    await tester.pumpAndSettle();
    expect(find.text(S.current.loanCorrectionBlockedTitle), findsOneWidget);
    await captureLoan(tester, 'correction_blocked');
    expect(repository.requests.records, isEmpty);
    await tester.tap(find.text(S.current.loanCorrectionViewActive));
    await tester.pumpAndSettle();
    expect(
      router.routeInformationProvider.value.uri.path,
      AppRoutes.loanRequest,
    );
    expect(find.text('10.12345678.3'), findsOneWidget);
  });
  testWidgets('pending submission blocks repeat taps, edits and system back', (
    tester,
  ) async {
    final repository = CorrectionRepository(
      SubmittedRequestStore(),
      CorrectionApplications(),
    )..pending = Completer<void>();
    final router = await mount(tester, repository);
    await tester.tap(find.byType(LoanCorrectionCard).first);
    await tester.tap(find.byType(AppCheckbox).last);
    await tester.pumpAndSettle();
    final position = tester.getCenter(
      find.text(S.current.loanCorrectionSubmit),
    );
    await tester.tapAt(position);
    await tester.pump();
    await tester.tapAt(position);
    await tester.tapAt(tester.getCenter(find.byType(LoanCorrectionCard).last));
    await tester.binding.handlePopRoute();
    await tester.pump();
    expect(repository.inputs, hasLength(1));
    expect(repository.inputs.single.payments, hasLength(1));
    expect(find.byType(LoanCorrectionScreen), findsOneWidget);
    expect(
      tester
          .element(find.byType(LoanCorrectionCard).first)
          .read<LoanCorrectionCubit>()
          .state
          .submissionStatus,
      RequestStatus.loading,
    );
    repository.pending!.complete();
    await tester.pumpAndSettle();
    expect(find.byType(LoanServiceResultSheet), findsOneWidget);
    router.pop();
    await tester.pumpAndSettle();
    expect(router.routeInformationProvider.value.uri.path, AppRoutes.home);
  });
  testWidgets('catalog failure retry and narrow enlarged text stay usable', (
    tester,
  ) async {
    final repository = CorrectionRepository(
      SubmittedRequestStore(),
      CorrectionApplications(),
    )..failCatalog = true;
    await mount(tester, repository, size: const Size(320, 812), scale: 1.5);
    expect(find.text(S.current.loanDeferralRetry), findsOneWidget);
    repository.failCatalog = false;
    await tester.tap(find.text(S.current.loanDeferralRetry));
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.byType(LoanCorrectionCard).first);
    await tester.tap(find.byType(LoanCorrectionCard).first);
    await tester.tap(find.byType(AppCheckbox).last);
    await tester.pumpAndSettle();
    await tester.tap(find.text(S.current.loanCorrectionSubmit));
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.text(S.current.loanDeferralReports));
    expect(find.text(S.current.loanDeferralReports), findsOneWidget);
  });
}
