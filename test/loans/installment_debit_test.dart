import 'dart:async';

import 'package:avp_ui/avp_ui.dart';
import 'package:flutter/material.dart';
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
import 'package:pishkhan_mobile/features/loans/data/repositories/mock_installment_debit_repository.dart';
import 'package:pishkhan_mobile/features/loans/domain/entities/installment_debit.dart';
import 'package:pishkhan_mobile/features/loans/domain/repositories/installment_debit_repository.dart';
import 'package:pishkhan_mobile/features/loans/domain/usecases/installment_debit_rules.dart';
import 'package:pishkhan_mobile/features/loans/presentation/installment_debit/cubit/installment_debit_cubit.dart';
import 'package:pishkhan_mobile/features/loans/presentation/installment_debit/screens/installment_debit_screen.dart';
import 'package:pishkhan_mobile/features/loans/presentation/installment_debit/widgets/debit_edit_content.dart';
import 'package:pishkhan_mobile/features/loans/presentation/installment_debit/widgets/debit_footer.dart';
import 'package:pishkhan_mobile/features/loans/presentation/installment_debit/widgets/debit_payer_card.dart';
import 'package:pishkhan_mobile/features/loans/presentation/shared/widgets/loan_service_result_sheet.dart';
import 'package:pishkhan_mobile/features/requests/data/repositories/mock_request_reports_repository.dart';
import 'package:pishkhan_mobile/features/requests/domain/entities/request_report.dart';
import 'package:pishkhan_mobile/generated/l10n.dart';

import 'loan_preview_support.dart';

final startTime = DateTime.utc(2026, 11, 30, 20, 25);

class DebitProbe extends MockInstallmentDebitRepository {
  DebitProbe(this.store) : super(store, delay: Duration.zero);
  final SubmittedRequestStore store;
  DateTime time = startTime;
  DebitReceipt? response;
  DebitBackingInquiry? inquiryResponse;
  bool failFetch = false;
  bool failPriority = false;
  bool losePriority = false;
  bool loseBacking = false;
  Completer<void>? hold;
  final priorityCalls = <DebitPriorityRequest>[];
  final backingCalls = <DebitBackingRequest>[];
  @override
  DateTime Function() get now =>
      () => time;
  @override
  Future<Result<DebitCatalog>> fetchCatalog() async {
    if (failFetch) {
      throw StateError('offline');
    }
    return super.fetchCatalog();
  }

  @override
  Future<Result<DebitBackingInquiry>> inquire(DebitInquiryInput input) async {
    return inquiryResponse == null
        ? super.inquire(input)
        : Success(inquiryResponse!);
  }

  @override
  Future<Result<DebitReceipt>> submitPriority(
    DebitPriorityRequest request,
  ) async {
    priorityCalls.add(request);
    await hold?.future;
    if (failPriority) {
      throw StateError('offline');
    }
    if (response != null) {
      return Success(response!);
    }
    final result = await super.submitPriority(request);
    if (losePriority) {
      losePriority = false;
      throw StateError('lost');
    }
    return result;
  }

  @override
  Future<Result<DebitReceipt>> submitBacking(
    DebitBackingRequest request,
  ) async {
    backingCalls.add(request);
    if (response != null) {
      return Success(response!);
    }
    final result = await super.submitBacking(request);
    if (loseBacking) {
      loseBacking = false;
      throw StateError('lost');
    }
    return result;
  }
}

Future<void> install(DebitProbe repository) async {
  configureDependencies();
  await getIt.unregister<InstallmentDebitRepository>();
  getIt.registerSingleton<InstallmentDebitRepository>(repository);
}

Future<DebitCatalog> catalog(DebitProbe r) async =>
    (await r.fetchCatalog() as Success<DebitCatalog>).data;
DebitPriorityRequest priority(
  DebitLoan loan,
  List<DebitPayer> payers,
  String key,
) => DebitPriorityRequest(
  loan: loan,
  orderedPayers: payers,
  consentVersion: MockInstallmentDebitRepository.consentVersion,
  idempotencyKey: key,
);
Future<DebitBackingInquiry> inquiry(
  DebitProbe r, {
  String number = '10-123-22345678-3',
}) async => (await r.inquire(
  DebitInquiryInput(
    loanNumber: number,
    nationalId: MockInstallmentDebitRepository.borrowerNationalId,
  ),
) as Success<DebitBackingInquiry>).data;
DebitBackingRequest backing(
  DebitBackingInquiry q,
  String key, {
  DebitDeposit? second,
}) => DebitBackingRequest(
  inquiry: q,
  first: q.eligibleDeposits.first,
  second: second,
  consentVersion: MockInstallmentDebitRepository.consentVersion,
  idempotencyKey: key,
);
void main() {
  setUpAll(() async {
    await loadLoanFonts();
    await S.load(const Locale('fa'));
  });
  tearDown(() => getIt.reset());
  Future<InstallmentDebitCubit> ready(DebitProbe r) async {
    await install(r);
    final c = InstallmentDebitCubit();
    addTearDown(c.close);
    await c.fetchCatalog();
    return c;
  }

  void edit(InstallmentDebitCubit c) {
    c.selectLoan(c.state.visibleLoans.first.loan);
    c.beginEdit();
  }

  void fill(InstallmentDebitCubit c) {
    c.requestAdd();
    c.updateLoanNumber('10-123-22345678-3');
    c.updateNationalId('0081234562');
  }

  test('catalog tabs use existing backing relationships, local switching and independent statuses', () async {
    final r = DebitProbe(SubmittedRequestStore());
    final c = await ready(r);
    expect(c.state.visibleLoans.length, 2);
    expect(c.state.visibleLoans.first.backingDepositCount, 5);
    c.selectTab(DebitTab.othersLoans);
    expect(c.state.visibleLoans.length, 2);
    expect(c.state.inquiryStatus, RequestStatus.initial);
    r.failFetch = true;
    await c.fetchCatalog();
    final message = c.state.message;
    r.failFetch = false;
    await c.fetchCatalog();
    expect(c.state.tab, DebitTab.othersLoans);
    expect(c.state.message, message);
  });
  test('draft deletion is reversible, own deposits protected and actual changes plus consent required', () async {
    final c = await ready(DebitProbe(SubmittedRequestStore()));
    edit(c);
    expect(c.state.draft.first.canRemove, isFalse);
    c.updateTermsAcceptance(true);
    expect(c.state.canSubmit, isFalse);
    c.requestDelete(c.state.draft[2].payer);
    c.consumeInteraction();
    expect(c.state.draft.length, 4);
    c.removePayer(c.state.deletingPayer!);
    expect(c.state.draft.length, 3);
    expect(c.state.canSubmit, isTrue);
    expect(c.state.selectedLoan!.payers.length, 4);
    c.requestBack();
    expect(c.state.effect, DebitEffect.discard);
    c.consumeInteraction();
    c.applyDiscardConfirmation(false);
    expect(c.state.step, DebitStep.edit);
    c.applyDiscardConfirmation(true);
    expect(c.state.step, DebitStep.details);
    c.beginEdit();
    expect(c.state.draft.length, 4);
    expect(c.state.termsAccepted, isFalse);
  });
  test('own loan reorder accepts all groups; others retain fixed order and allow only borrower-adjacent slots', () async {
    final data = await catalog(DebitProbe(SubmittedRequestStore()));
    final own = data.loans.first;
    final ownDraft = debitPayerViews(own, draft: own.payers);
    expect(reorderDebitPayers(own, ownDraft, 1, 3).last.payer, own.payers[1]);
    expect(isDebitOrderAllowed(own, own.payers.sublist(1)), isFalse);
    final other = data.loans[2];
    final draft = debitPayerViews(other, draft: other.payers);
    expect(identical(reorderDebitPayers(other, draft, 1, 0), draft), isTrue);
    expect(identical(reorderDebitPayers(other, draft, 0, 2), draft), isTrue);
    final moved = reorderDebitPayers(other, draft, 0, 4);
    expect(moved[4].payer, other.payers.first);
    expect(
      isDebitOrderAllowed(other, moved.map((r) => r.payer).toList()),
      isTrue,
    );
    expect(isDebitOrderAllowed(other, [...other.payers.reversed]), isFalse);
  });
  test('priority request is daily per loan; pending removal remains visible and midnight applies it', () async {
    final r = DebitProbe(SubmittedRequestStore());
    final data = await catalog(r);
    final loan = data.loans.first;
    final order = [loan.payers[0], loan.payers[3], loan.payers[1]];
    final request = priority(loan, order, 'one');
    final result = await r.submitPriority(request) as Success<DebitReceipt>;
    expect(result.data.effectiveAt, DateTime.utc(2026, 11, 30, 20, 30));
    expect(result.data.loan.canEditPriority, isFalse);
    final views = debitPayerViews(result.data.loan);
    expect(views.last.pendingRemoval, isTrue);
    expect(views.last.priority, isNull);
    expect(
      await r.submitPriority(priority(loan, order, 'two')),
      isA<Err<DebitReceipt>>(),
    );
    final other = data.loans[1];
    expect(
      await r.submitPriority(
        priority(other, other.payers.reversed.toList(), 'other'),
      ),
      isA<Success<DebitReceipt>>(),
    );
    expect(
      (await r.submitPriority(request) as Success<DebitReceipt>).data,
      result.data,
    );
    r.time = result.data.effectiveAt;
    final refreshed = (await catalog(r)).loans.first;
    expect(refreshed.payers, order);
    expect(refreshed.pendingPriority, isNull);
    expect(refreshed.canEditPriority, isTrue);
  });
  test('other loan pending removals retain original slot without consuming a priority number', () async {
    final r = DebitProbe(SubmittedRequestStore());
    final loan = (await catalog(r)).loans[2];
    final result = await r.submitPriority(
      priority(loan, loan.payers.sublist(1), 'delete'),
    ) as Success<DebitReceipt>;
    final views = debitPayerViews(result.data.loan);
    expect(views.first.pendingRemoval, isTrue);
    expect(views[1].priority, 1);
  });
  test('retry after lost response reuses key and records once; changed draft receives a new key', () async {
    final r = DebitProbe(SubmittedRequestStore())..losePriority = true;
    final c = await ready(r);
    edit(c);
    c.reorderPayers(1, 2);
    c.updateTermsAcceptance(true);
    await c.submitPriority();
    expect(c.state.priorityStatus, RequestStatus.failure);
    final message = c.state.message;
    await c.submitPriority();
    expect(r.priorityCalls.first, r.priorityCalls.last);
    expect(r.store.records.length, 1);
    expect(c.state.message, message);
    expect(c.state.effect, DebitEffect.receipt);
    c.consumeInteraction();
    c.applyReceiptResult(null);
    c.requestBack();
    c.selectLoan(c.state.visibleLoans.last.loan);
    c.beginEdit();
    c.reorderPayers(1, 2);
    c.updateTermsAcceptance(true);
    await c.submitPriority();
    expect(
      r.priorityCalls.last.idempotencyKey,
      isNot(r.priorityCalls.first.idempotencyKey),
    );
  });
  test('repeated failures publish operation terminal transitions; effects remain independent', () async {
    final r = DebitProbe(SubmittedRequestStore())..failPriority = true;
    final c = await ready(r);
    edit(c);
    c.reorderPayers(1, 2);
    c.updateTermsAcceptance(true);
    await c.submitPriority();
    final statuses = <RequestStatus>[];
    final sub = c.stream.listen((s) => statuses.add(s.priorityStatus));
    await c.submitPriority();
    await Future<void>.delayed(Duration.zero);
    expect(statuses, [RequestStatus.loading, RequestStatus.failure]);
    c.requestTerms();
    expect(c.state.effect, DebitEffect.termsUnavailable);
    c.consumeInteraction();
    r.failPriority = false;
    await c.submitPriority();
    expect(c.state.effect, DebitEffect.receipt);
    await sub.cancel();
  });
  test('Persian inputs normalize, inquiry binds both fields and optional second cannot duplicate first', () async {
    final c = await ready(DebitProbe(SubmittedRequestStore()));
    fill(c);
    c.updateNationalId('۰۰۸۱۲۳۴۵۶۲');
    expect(c.state.canInquire, isTrue);
    await c.inquireLoan();
    c.updateTermsAcceptance(true);
    expect(c.state.canSubmit, isFalse);
    final choices = c.state.inquiry!.eligibleDeposits;
    c.selectSecondDeposit(DebitDepositChoice(choices[1]));
    c.selectFirstDeposit(choices[1]);
    expect(c.state.secondChoice, isNull);
    expect(c.state.secondChoices.any((x) => x.deposit == choices[1]), isFalse);
    expect(c.state.canSubmit, isTrue);
    c.selectSecondDeposit(const DebitDepositChoice());
    expect(c.state.secondChoice!.deposit, isNull);
    c.updateLoanNumber('10-123-22345678-1');
    expect(c.state.inquiry, isNull);
    expect(c.state.canSubmit, isFalse);
    c.updateNationalId('1111111111');
    expect(c.state.isNationalIdError, isTrue);
    expect(c.state.canInquire, isFalse);
  });
  test('inquiry rejects different borrower, duplicate accounts and expired token; add applies next day', () async {
    final r = DebitProbe(SubmittedRequestStore());
    await catalog(r);
    expect(
      await r.inquire(
        const DebitInquiryInput(
          loanNumber: '10-123-22345678-2',
          nationalId: '0081234562',
        ),
      ),
      isA<Err<DebitBackingInquiry>>(),
    );
    final q = await inquiry(r);
    expect(
      await r.submitBacking(
        backing(q, 'duplicate', second: q.eligibleDeposits.first),
      ),
      isA<Err<DebitReceipt>>(),
    );
    final request = backing(q, 'add');
    final result = await r.submitBacking(request) as Success<DebitReceipt>;
    expect(visibleDebitLoans(await catalog(r), DebitTab.othersLoans).length, 2);
    expect(
      await r.submitBacking(backing(q, 'again')),
      isA<Err<DebitReceipt>>(),
    );
    expect(
      (await inquiry(r)).eligibleDeposits,
      isNot(contains(q.eligibleDeposits.first)),
    );
    expect(
      (await r.submitBacking(request) as Success<DebitReceipt>).data,
      result.data,
    );
    r.time = result.data.effectiveAt;
    final data = await catalog(r);
    expect(visibleDebitLoans(data, DebitTab.othersLoans).length, 3);
    r.time = r.time.add(const Duration(minutes: 11));
    expect(
      await r.submitBacking(backing(q, 'expired')),
      isA<Err<DebitReceipt>>(),
    );
  });
  test('expired submission exposes re-inquiry; lost-response retry retains bound quote and idempotency', () async {
    final r = DebitProbe(SubmittedRequestStore());
    final c = await ready(r);
    fill(c);
    await c.inquireLoan();
    c.selectFirstDeposit(c.state.inquiry!.eligibleDeposits.first);
    c.updateTermsAcceptance(true);
    r.time = r.time.add(const Duration(minutes: 11));
    await c.submitBacking();
    expect(c.state.requiresNewInquiry, isTrue);
    expect(c.state.canSubmit, isFalse);
    await c.inquireLoan();
    expect(c.state.requiresNewInquiry, isFalse);
    expect(c.state.firstDeposit, isNull);
    c.selectFirstDeposit(c.state.inquiry!.eligibleDeposits.first);
    c.updateTermsAcceptance(true);
    r.loseBacking = true;
    await c.submitBacking();
    expect(c.state.requiresNewInquiry, isFalse);
    expect(c.state.canSubmit, isTrue);
    await c.submitBacking();
    expect(r.backingCalls.last, r.backingCalls[r.backingCalls.length - 2]);
    expect(r.store.records.length, 1);
  });
  test('concurrent submissions cannot add same account twice', () async {
    final r = DebitProbe(SubmittedRequestStore());
    final q = await inquiry(r);
    final results = await Future.wait([
      r.submitBacking(backing(q, 'a')),
      r.submitBacking(backing(q, 'b')),
    ]);
    expect(results.whereType<Success<DebitReceipt>>().length, 1);
    expect(r.store.records.length, 1);
  });
  test('report cancellation before effective time prevents application but retains daily limit', () async {
    final r = DebitProbe(SubmittedRequestStore());
    final loan = (await catalog(r)).loans.first;
    final receipt = (await r.submitPriority(
      priority(loan, loan.payers.reversed.toList(), 'p'),
    ) as Success<DebitReceipt>).data;
    final reports = MockRequestReportsRepository(
      submittedRequests: r.store,
      now: () => r.time,
    );
    await reports.fetchReports();
    expect(
      await reports.cancelRequest(
        trackingId: receipt.trackingId,
        idempotencyKey: 'cancel',
      ),
      isA<Success<RequestReport>>(),
    );
    final sameDay = (await catalog(r)).loans.first;
    expect(sameDay.pendingPriority, isNull);
    expect(sameDay.canEditPriority, isFalse);
    r.time = receipt.effectiveAt;
    expect((await catalog(r)).loans.first.payers, loan.payers);
  });
  test('report completes at effective time and rejects stale-cache cancellation after deadline', () async {
    final r = DebitProbe(SubmittedRequestStore());
    final q = await inquiry(r);
    final receipt = (await r.submitBacking(
      backing(q, 'add'),
    ) as Success<DebitReceipt>).data;
    final reports = MockRequestReportsRepository(
      submittedRequests: r.store,
      now: () => r.time,
    );
    await reports.fetchReports();
    r.time = receipt.effectiveAt;
    expect(
      await reports.cancelRequest(
        trackingId: receipt.trackingId,
        idempotencyKey: 'late',
      ),
      isA<Err<RequestReport>>(),
    );
    final data =
        (await reports.fetchReports() as Success<RequestReportCatalog>).data;
    expect(
      data.reports
          .singleWhere((x) => x.trackingId == receipt.trackingId)
          .status,
      ReportRequestStatus.completed,
    );
  });

  test(
    'mismatched inquiry and receipt never publish another loan snapshot',
    () async {
      final r = DebitProbe(SubmittedRequestStore());
      final c = await ready(r);
      fill(c);
      r.inquiryResponse = await inquiry(r, number: '10-123-22345678-1');
      await c.inquireLoan();
      expect(c.state.inquiryStatus, RequestStatus.failure);
      expect(c.state.inquiry, isNull);
      r.inquiryResponse = null;
      await c.inquireLoan();
      c.selectFirstDeposit(c.state.inquiry!.eligibleDeposits.first);
      c.updateTermsAcceptance(true);
      r.response = DebitReceipt(
        trackingId: 'wrong',
        operation: DebitOperation.addBacking,
        loan: c.state.catalog!.loans.first,
        createdAt: r.time,
        effectiveAt: debitNextBankDay(r.time),
      );
      await c.submitBacking();
      expect(c.state.backingStatus, RequestStatus.failure);
      expect(c.state.receipt, isNull);
      c.applyDiscardConfirmation(true);
      edit(c);
      c.reorderPayers(1, 2);
      c.updateTermsAcceptance(true);
      r.response = DebitReceipt(
        trackingId: 'wrong',
        operation: DebitOperation.priority,
        loan: c.state.selectedLoan!,
        createdAt: r.time,
        effectiveAt: debitNextBankDay(r.time),
      );
      await c.submitPriority();
      expect(c.state.priorityStatus, RequestStatus.failure);
      expect(c.state.selectedLoan!.pendingPriority, isNull);
    },
  );

  Future<GoRouter> mount(
    WidgetTester tester,
    DebitProbe r, {
    Size size = const Size(375, 812),
    double scale = 1,
  }) async {
    tester.view.physicalSize = size;
    tester.view.devicePixelRatio = 1;
    tester.view.padding = const FakeViewPadding(top: 24, bottom: 40);
    tester.view.viewPadding = const FakeViewPadding(top: 24, bottom: 40);
    addTearDown(tester.view.reset);
    await install(r);
    final session = RouterSession(true);
    final router = createAppRouter(
      session: session,
      initialLocation: AppRoutes.home,
      homeBuilder: (context) => Scaffold(
        body: AppButton(
          label: 'debit-entry',
          onPressed: () =>
              ServiceRegistry.openCardService(context, 'loan-deposit'),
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
    await tester.tap(find.text('debit-entry'));
    await tester.pumpAndSettle();
    return router;
  }

  InstallmentDebitCubit cubit(WidgetTester t) =>
      t.element(find.byType(DebitFooter)).read<InstallmentDebitCubit>();
  Future<void> tap(WidgetTester t, String text) async {
    final f = find.text(text).first;
    await t.ensureVisible(f);
    await t.tap(f);
    await t.pumpAndSettle();
  }

  testWidgets(
    'my-loan overview, details, drag, delete confirmation, consent, receipt and locked pending details',
    (t) async {
      final r = DebitProbe(SubmittedRequestStore());
      await mount(t, r);
      expect(find.byType(InstallmentDebitScreen), findsOneWidget);
      await captureLoan(t, 'debit-45630');
      await tap(t, S.current.debitViewEdit);
      await captureLoan(t, 'debit-48241');
      await tap(t, S.current.debitEditPriority);
      await captureLoan(t, 'debit-48267');
      final c = cubit(t);
      final drag = find.byType(ReorderableDragStartListener).first;
      final gesture = await t.startGesture(t.getCenter(drag));
      await t.pump(const Duration(milliseconds: 100));
      await gesture.moveBy(const Offset(0, 20));
      await t.pump(const Duration(milliseconds: 100));
      await gesture.moveBy(const Offset(0, 180));
      await t.pump(const Duration(milliseconds: 400));
      await gesture.up();
      await t.pumpAndSettle();
      expect(c.state.hasPriorityChanges, isTrue);
      await captureLoan(t, 'debit-48304');
      c.requestDelete(
        c.state.draft.firstWhere((x) => x.payer.name == 'سامان پارسی').payer,
      );
      await t.pumpAndSettle();
      await captureLoan(t, 'debit-48487');
      final beforeDeletion = c.state.draft;
      await tap(t, S.current.supporterCancel);
      expect(c.state.draft, beforeDeletion);
      c.requestDelete(
        c.state.draft.firstWhere((x) => x.payer.name == 'سامان پارسی').payer,
      );
      await t.pumpAndSettle();
      await t.tapAt(const Offset(8, 80));
      await t.pumpAndSettle();
      expect(c.state.draft, beforeDeletion);
      c.requestDelete(
        c.state.draft.firstWhere((x) => x.payer.name == 'سامان پارسی').payer,
      );
      await t.pumpAndSettle();
      await tap(t, S.current.debitDeleteConfirm);
      expect(c.state.draft.length, beforeDeletion.length - 1);
      c.updateTermsAcceptance(true);
      await t.pumpAndSettle();
      await captureLoan(t, 'debit-48342');
      await tap(t, S.current.debitSubmitChanges);
      expect(find.byType(LoanServiceResultSheet), findsOneWidget);
      await captureLoan(t, 'debit-48407');
      await tap(t, S.current.backLabel);
      await captureLoan(t, 'debit-48378');
      expect(find.text(S.current.debitPendingRemoval), findsOneWidget);
      expect(t.takeException(), isNull);
    },
  );
  testWidgets(
    'other-loan cards, fixed payer blocks, own-only editing and pending removal',
    (t) async {
      await mount(t, DebitProbe(SubmittedRequestStore()));
      await tap(t, S.current.debitOthersTab);
      await captureLoan(t, 'debit-45646');
      await tap(t, S.current.debitViewEdit);
      await captureLoan(t, 'debit-47799');
      await tap(t, S.current.debitEditPriority);
      await captureLoan(t, 'debit-47876');
      final c = cubit(t);
      c.reorderPayers(0, 4);
      await t.pumpAndSettle();
      await captureLoan(t, 'debit-47997');
      c.requestDelete(c.state.draft.firstWhere((x) => x.payer.isMine).payer);
      await t.pumpAndSettle();
      await captureLoan(t, 'debit-45106');
      await tap(t, S.current.debitDeleteConfirm);
      c.updateTermsAcceptance(true);
      await t.pumpAndSettle();
      await captureLoan(t, 'debit-48119');
      await tap(t, S.current.debitSubmitChanges);
      await captureLoan(t, 'debit-45236');
      await tap(t, S.current.backLabel);
      await captureLoan(t, 'debit-47836');
      expect(t.takeException(), isNull);
    },
  );
  testWidgets(
    'add authored fields, inquiry, typed choices, always-visible terms and receipt reports navigation',
    (t) async {
      final router = await mount(t, DebitProbe(SubmittedRequestStore()));
      await tap(t, S.current.debitOthersTab);
      await tap(t, S.current.debitAddAction);
      await captureLoan(t, 'debit-45664');
      expect(find.text(S.current.loanDeferralTerms), findsOneWidget);
      final c = cubit(t);
      c.updateLoanNumber('10-123-22345678-3');
      c.updateNationalId('0081234562');
      await t.pumpAndSettle();
      await captureLoan(t, 'debit-47541');
      await tap(t, S.current.debitInquire);
      await captureLoan(t, 'debit-47566');
      c.selectFirstDeposit(c.state.inquiry!.eligibleDeposits.first);
      c.selectSecondDeposit(
        DebitDepositChoice(c.state.inquiry!.eligibleDeposits[1]),
      );
      c.updateTermsAcceptance(true);
      await t.pumpAndSettle();
      await captureLoan(t, 'debit-47673');
      await tap(t, S.current.loanCorrectionSubmit);
      await captureLoan(t, 'debit-47714');
      await tap(t, S.current.depositCreditReports);
      expect(
        router.routerDelegate.currentConfiguration.last.matchedLocation,
        AppRoutes.requestReports,
      );
      expect(t.takeException(), isNull);
    },
  );
  testWidgets(
    'pending submit blocks repeated click and Back; compact edit/add controls stay reachable',
    (t) async {
      final r = DebitProbe(SubmittedRequestStore())..hold = Completer<void>();
      await mount(t, r, size: const Size(320, 640), scale: 1.3);
      await tap(t, S.current.debitViewEdit);
      await tap(t, S.current.debitEditPriority);
      final c = cubit(t);
      c.reorderPayers(1, 2);
      c.updateTermsAcceptance(true);
      await t.pumpAndSettle();
      expect(find.byType(DebitEditContent), findsOneWidget);
      await captureLoan(t, 'debit-compact-edit');
      final pos = t.getCenter(find.text(S.current.debitSubmitChanges));
      await t.tapAt(pos);
      await t.pump();
      await t.tapAt(pos);
      await t.binding.handlePopRoute();
      await t.pump();
      expect(c.state.step, DebitStep.edit);
      expect(r.priorityCalls.length, 1);
      r.hold!.complete();
      await t.pumpAndSettle();
      await tap(t, S.current.backLabel);
      c.requestBack();
      await t.pumpAndSettle();
      await tap(t, S.current.debitOthersTab);
      await tap(t, S.current.debitAddAction);
      t.view.viewInsets = const FakeViewPadding(bottom: 240);
      await t.pumpAndSettle();
      await t.ensureVisible(find.byType(TextField).first);
      await t.enterText(find.byType(TextField).first, '10-123-22345678-3');
      await t.ensureVisible(find.byType(TextField).last);
      await t.enterText(find.byType(TextField).last, '0081234562');
      await t.pumpAndSettle();
      expect(c.state.canInquire, isTrue);
      await captureLoan(t, 'debit-compact-keyboard');
      expect(find.byType(DebitPayerCard), findsNothing);
      expect(t.takeException(), isNull);
    },
  );
}
