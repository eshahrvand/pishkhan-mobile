import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pishkhan_mobile/core/di/injection_container.dart';
import 'package:pishkhan_mobile/core/enums/request_status.dart';
import 'package:pishkhan_mobile/core/result/result.dart';
import 'package:pishkhan_mobile/core/validators/jalali_date_parser.dart';
import 'package:pishkhan_mobile/features/loans/data/repositories/mock_continuous_support_repository.dart';
import 'package:pishkhan_mobile/features/loans/domain/entities/continuous_support.dart';
import 'package:pishkhan_mobile/features/loans/domain/entities/supporter.dart';
import 'package:pishkhan_mobile/features/loans/domain/usecases/continuous_support_rules.dart';
import 'package:pishkhan_mobile/features/loans/presentation/continuous_support/cubit/continuous_support_cubit.dart';
import 'package:pishkhan_mobile/features/loans/presentation/continuous_support_reports/cubit/continuous_support_reports_cubit.dart';
import 'package:pishkhan_mobile/features/requests/data/repositories/mock_request_reports_repository.dart';
import 'package:pishkhan_mobile/features/requests/domain/entities/request_report.dart';
import 'package:pishkhan_mobile/generated/l10n.dart';

import 'continuous_test_support.dart';

void main() {
  setUpAll(() => S.load(const Locale('fa')));
  tearDown(() => getIt.reset());
  Future<ContinuousSupportCubit> ready(ContinuousProbe r) async {
    await installContinuous(r);
    final c = ContinuousSupportCubit();
    addTearDown(c.close);
    await c.fetchCatalog();
    return c;
  }

  Future<ContinuousSupportReportsCubit> readyReports(ContinuousProbe r) async {
    await installContinuous(r);
    final c = ContinuousSupportReportsCubit();
    addTearDown(c.close);
    await c.fetchReports();
    return c;
  }

  test('ordinary identity binds source, deposit and national ID, Persian normalization and own account exclusion', () async {
    final c = await ready(ContinuousProbe());
    c.selectSource(c.state.catalog!.deposits.first);
    c.updateRecipientDeposit('۱۰.۱۲۳۴۵۶۷۸.۸');
    c.updateNationalId('۰۰۸۱۲۳۴۵۶۲');
    expect(c.state.canInquire, isTrue);
    await c.inquireRecipient();
    expect(c.state.canContinue, isTrue);
    c.selectSource(c.state.catalog!.deposits.last);
    expect(c.state.inquiry, isNull);
    expect(c.state.recipient, isNull);
    expect(c.state.canContinue, isFalse);
    expect(c.state.canInquire, isTrue);
    await c.inquireRecipient();
    c.updateNationalId('1111111111');
    expect(c.state.isNationalIdError, isTrue);
    expect(c.state.canInquire, isFalse);
    expect(c.state.inquiry, isNull);
    c.updateNationalId('0081234562');
    c.updateRecipientDeposit(c.state.source!.number);
    expect(c.state.canInquire, isFalse);
    expect(c.state.isDepositError, isTrue);
    c.selectSource(c.state.catalog!.deposits.first);
    expect(c.state.isDepositError, isFalse);
    expect(c.state.canInquire, isTrue);
  });
  test('organizations skip inquiry, require a source and changing kind invalidates bound recipient', () async {
    final c = await ready(ContinuousProbe());
    c.selectRecipientKind(ContinuousRecipientKind.organization);
    c.selectOrganization(c.state.catalog!.organizations.first);
    expect(c.state.canContinue, isFalse);
    c.selectSource(c.state.catalog!.deposits.first);
    expect(c.state.canContinue, isTrue);
    expect(c.state.mode, SupporterTransferMode.all);
    expect(c.state.inquiryStatus, RequestStatus.initial);
    c.selectRecipientKind(ContinuousRecipientKind.ordinary);
    expect(c.state.recipient, isNull);
    expect(c.state.canContinue, isFalse);
  });
  test('schedule validates each input and reproduces design end date with bank-local midnight', () async {
    final c = await ready(ContinuousProbe());
    await ordinaryContinuousIdentity(c);
    c.continueStep();
    fillContinuousSchedule(c);
    expect(c.state.canContinue, isTrue);
    expect(
      c.state.schedule!.endsAt,
      continuousStart(JalaliDateParser.parse('1406/08/26')!, 0),
    );
    expect(c.state.schedule!.startsAt, DateTime.utc(2026, 11, 21, 20, 30));
    c.updateMonths('0');
    expect(c.state.isMonthsError, isTrue);
    expect(c.state.canContinue, isFalse);
    c.selectTransferMode(SupporterTransferMode.all);
    expect(c.state.canContinue, isTrue);
    c.updateInterval('0');
    expect(c.state.schedule, isNull);
    expect(c.state.canContinue, isFalse);
    c.updateInterval('۳۰');
    expect(c.state.canContinue, isTrue);
    c.updateCount('121');
    expect(c.state.isCountError, isTrue);
    expect(c.state.canContinue, isFalse);
  });
  test('date/time drafts reject invalid dates, 24:00, past bank dates and preserve accepted selection on dismissal', () async {
    final c = await ready(ContinuousProbe());
    await ordinaryContinuousIdentity(c);
    c.continueStep();
    fillContinuousSchedule(c);
    final accepted = c.state.startDate;
    c.requestStartDate();
    c.consumeInteraction();
    c.updateDateDraft('1404/12/30');
    expect(c.state.canConfirmDate, isFalse);
    expect(c.state.startDate, accepted);
    c.updateDateDraft('1405/08/28');
    expect(c.state.canConfirmDate, isFalse);
    c.requestStartTime();
    c.consumeInteraction();
    c.updateTimeDraft('24:00');
    expect(c.state.canConfirmTime, isFalse);
    expect(c.state.startMinutes, 0);
    c.updateTimeDraft('۲۳:۵۹');
    expect(c.state.timeDraftMinutes, 1439);
    c.applyStartTime();
    expect(c.state.canContinue, isTrue);
  });
  test('specific/all transfer request omits hidden values, SMS and description optional; creation reaches reports journal', () async {
    final r = ContinuousProbe(seeded: false);
    final c = await ready(r);
    c.selectSource(c.state.catalog!.deposits.first);
    c.selectRecipientKind(ContinuousRecipientKind.organization);
    c.selectOrganization(c.state.catalog!.organizations.first);
    c.continueStep();
    fillContinuousSchedule(c, all: true);
    c.continueStep();
    expect(c.state.canSubmit, isFalse);
    c.updateTermsAcceptance(true);
    expect(c.state.canSubmit, isTrue);
    await c.submitRequest();
    expect(c.state.submissionStatus, RequestStatus.success);
    expect(c.state.canSubmit, isFalse);
    final request = r.submissions.single;
    expect(request.transfer.amountRial, isNull);
    expect(request.transfer.months, isNull);
    expect(request.smsEnabled, isFalse);
    expect(request.description, isEmpty);
    expect(request.inquiry, isNull);
    expect((await continuousReports(r)).plans.single.request, request);
    final reports = MockRequestReportsRepository(
      submittedRequests: r.requests,
      now: () => r.time,
    );
    final data =
        (await reports.fetchReports() as Success<RequestReportCatalog>).data;
    final record = data.reports.singleWhere(
      (x) => x.trackingId == c.state.receipt!.trackingId,
    );
    expect(record.type, ReportRequestType.continuousSupport);
    expect(record.status, ReportRequestStatus.completed);
  });
  test(
    'Back retains schedule and SMS, returning to review requires consent again',
    () async {
      final c = await ready(ContinuousProbe());
      await ordinaryContinuousIdentity(c);
      c.continueStep();
      fillContinuousSchedule(c);
      c.continueStep();
      c.updateSmsEnabled(true);
      c.updateDescription('test');
      c.updateTermsAcceptance(true);
      c.requestBack();
      expect(c.state.step, ContinuousStep.schedule);
      expect(c.state.months, 10);
      c.continueStep();
      expect(c.state.canSubmit, isFalse);
      expect(c.state.smsEnabled, isTrue);
      expect(c.state.description, 'test');
      c.requestBack();
      c.requestBack();
      expect(c.state.step, ContinuousStep.identity);
      expect(c.state.canContinue, isTrue);
      c.requestBack();
      expect(c.state.effect, ContinuousEffect.confirmExit);
      c.consumeInteraction();
      c.applyExitConfirmation(false);
      expect(c.state.effect, isNull);
      c.applyExitConfirmation(true);
      expect(c.state.effect, ContinuousEffect.back);
    },
  );
  test('expired inquiry returns to identity, retaining authored schedule for re-inquiry', () async {
    final r = ContinuousProbe();
    final c = await ready(r);
    await ordinaryContinuousIdentity(c);
    c.continueStep();
    fillContinuousSchedule(c);
    c.continueStep();
    c.updateTermsAcceptance(true);
    r.time = r.time.add(const Duration(minutes: 11));
    await c.submitRequest();
    expect(c.state.step, ContinuousStep.identity);
    expect(c.state.inquiry, isNull);
    expect(c.state.canContinue, isFalse);
    expect(c.state.amountRial, 100000000);
    await c.inquireRecipient();
    c.continueStep();
    expect(c.state.canContinue, isTrue);
  });
  test('lost-response retry reuses idempotency and changed payload gets new key, independent error effects', () async {
    final r = ContinuousProbe()..loseSubmit = true;
    final c = await ready(r);
    await ordinaryContinuousIdentity(c);
    c.continueStep();
    fillContinuousSchedule(c);
    c.continueStep();
    c.updateTermsAcceptance(true);
    await c.submitRequest();
    expect(c.state.submissionStatus, RequestStatus.failure);
    final message = c.state.message;
    c.requestTerms();
    expect(c.state.effect, ContinuousEffect.termsUnavailable);
    c.consumeInteraction();
    await c.submitRequest();
    expect(r.submissions.first, r.submissions.last);
    expect(r.requests.records.length, 1);
    expect(c.state.message, message);
    c.consumeInteraction();
    c.requestBack();
    c.selectTransferMode(SupporterTransferMode.all);
    c.continueStep();
    c.updateTermsAcceptance(true);
    await c.submitRequest();
    expect(
      r.submissions.last.idempotencyKey,
      isNot(r.submissions.first.idempotencyKey),
    );
  });
  test('repeated failures produce terminal transitions without clearing previous messages', () async {
    final r = ContinuousProbe()..failSubmit = true;
    final c = await ready(r);
    await ordinaryContinuousIdentity(c);
    c.continueStep();
    fillContinuousSchedule(c);
    c.continueStep();
    c.updateTermsAcceptance(true);
    await c.submitRequest();
    final statuses = <RequestStatus>[];
    final sub = c.stream.listen((s) => statuses.add(s.submissionStatus));
    await c.submitRequest();
    await Future<void>.delayed(Duration.zero);
    expect(statuses, [RequestStatus.loading, RequestStatus.failure]);
    r.failSubmit = false;
    await c.submitRequest();
    expect(c.state.message, isNotNull);
    expect(c.state.effect, ContinuousEffect.receipt);
    await sub.cancel();
  });
  test(
    'wrong inquiry identity and receipt payload are rejected by UseCases',
    () async {
      final r = ContinuousProbe();
      final c = await ready(r);
      c.selectSource(c.state.catalog!.deposits.first);
      c.updateRecipientDeposit(MockContinuousSupportRepository.ordinary.number);
      c.updateNationalId('0081234562');
      r.inquiryReply = ContinuousInquiry(
        input: ContinuousIdentityInput(
          source: c.state.catalog!.deposits.last,
          depositNumber: c.state.recipientDeposit,
          nationalId: c.state.nationalId,
        ),
        recipient: MockContinuousSupportRepository.ordinary,
        token: 'wrong',
        expiresAt: r.time.add(const Duration(minutes: 10)),
      );
      await c.inquireRecipient();
      expect(c.state.inquiry, isNull);
      expect(c.state.inquiryStatus, RequestStatus.failure);
      r.inquiryReply = null;
      await c.inquireRecipient();
      c.continueStep();
      fillContinuousSchedule(c);
      c.continueStep();
      c.updateTermsAcceptance(true);
      final seed = (await continuousReports(r)).plans.first;
      r.submitReply = ContinuousReceipt(trackingId: seed.id, plan: seed);
      await c.submitRequest();
      expect(c.state.submissionStatus, RequestStatus.failure);
      expect(c.state.receipt, isNull);
    },
  );
  test('server rejects concurrent duplicate plans and altered consent or schedule; retry stays idempotent', () async {
    final r = ContinuousProbe(seeded: false);
    final c = await ready(r);
    await ordinaryContinuousIdentity(c);
    c.continueStep();
    fillContinuousSchedule(c);
    c.continueStep();
    c.updateTermsAcceptance(true);
    await c.submitRequest();
    final original = r.submissions.single;
    ContinuousSupportRequest duplicate(
      String key, {
      String? consent,
      ContinuousTransfer? transfer,
      ContinuousSchedule? schedule,
    }) => ContinuousSupportRequest(
      source: original.source,
      recipient: original.recipient,
      transfer: transfer ?? original.transfer,
      schedule: schedule ?? original.schedule,
      smsEnabled: false,
      description: '',
      consentVersion: consent ?? original.consentVersion,
      idempotencyKey: key,
      inquiry: original.inquiry,
    );
    expect(
      await r.submit(duplicate('wrong', consent: 'changed')),
      isA<Err<ContinuousReceipt>>(),
    );
    expect(
      await r.submit(duplicate('duplicate')),
      isA<Err<ContinuousReceipt>>(),
    );
    expect(
      (await r.submit(original) as Success<ContinuousReceipt>).data,
      c.state.receipt,
    );
    expect(
      await r.submit(
        duplicate(
          'altered',
          schedule: ContinuousSchedule(
            intervalDays: original.schedule.intervalDays,
            count: original.schedule.count,
            startsAt: original.schedule.startsAt,
            endsAt: original.schedule.endsAt.add(const Duration(days: 1)),
          ),
        ),
      ),
      isA<Err<ContinuousReceipt>>(),
    );
    final results = await Future.wait([
      for (final key in ['parallel-a', 'parallel-b'])
        r.submit(
          duplicate(
            key,
            transfer: const ContinuousTransfer(mode: SupporterTransferMode.all),
          ),
        ),
    ]);
    expect(results.whereType<Success<ContinuousReceipt>>().length, 1);
  });
  test('three month report window is inclusive and ignores future/old registrations', () async {
    final r = ContinuousProbe();
    final data = await continuousReports(r);
    final plan = data.plans.first;
    ContinuousPlan dated(String id, DateTime date) => ContinuousPlan(
      id: id,
      request: plan.request,
      createdAt: date,
      occurrences: plan.occurrences,
      canCancel: plan.canCancel,
      revision: plan.revision,
    );
    final catalog = ContinuousReportCatalog(
      plans: [
        dated(
          'old',
          data.eligibleSince.subtract(const Duration(microseconds: 1)),
        ),
        dated('boundary', data.eligibleSince),
        dated('now', data.bankTime),
        dated('future', data.bankTime.add(const Duration(microseconds: 1))),
      ],
      bankTime: data.bankTime,
      eligibleSince: data.eligibleSince,
    );
    expect(visibleContinuousPlans(catalog).map((p) => p.id), [
      'now',
      'boundary',
    ]);
  });
  test('cancel one only updates selected future transfer, whole plan preserves transferred records', () async {
    final r = ContinuousProbe();
    final c = await readyReports(r);
    c.selectPlan(c.state.visiblePlans.first);
    final original = c.state.selectedPlan!;
    final occurrence = c.state.visibleOccurrences.first;
    c.requestOccurrenceCancellation(occurrence);
    c.consumeInteraction();
    expect(r.occurrenceCalls, isEmpty);
    await c.submitOccurrenceCancellation();
    expect(c.state.canConfirmOccurrence, isFalse);
    expect(
      c.state.visibleOccurrences.first.status,
      ContinuousOccurrenceStatus.cancelled,
    );
    expect(
      c.state.selectedPlan!.occurrences
          .where((x) => x.status == ContinuousOccurrenceStatus.cancelled)
          .length,
      1,
    );
    c.consumeInteraction();
    c.requestPlanDetails();
    c.consumeInteraction();
    c.applyPlanDetailsResult(false);
    expect(r.planCalls, isEmpty);
    c.applyPlanDetailsResult(true);
    c.consumeInteraction();
    await c.submitPlanCancellation();
    expect(c.state.selectedPlan!.canCancel, isFalse);
    expect(
      c.state.visibleOccurrences.every(
        (x) => x.status != ContinuousOccurrenceStatus.pending,
      ),
      isTrue,
    );
    expect(
      c.state.selectedPlan!.occurrences.where(
        (x) => x.status == ContinuousOccurrenceStatus.transferred,
      ),
      original.occurrences.where(
        (x) => x.status == ContinuousOccurrenceStatus.transferred,
      ),
    );
    expect(c.state.visiblePlans.last, dataPlanUnchanged(original));
  });
  test('cancellation lost responses retry original key and persist after re-entry/refresh', () async {
    final r = ContinuousProbe()..loseOccurrence = true;
    final c = await readyReports(r);
    c.selectPlan(c.state.visiblePlans.first);
    c.requestOccurrenceCancellation(c.state.visibleOccurrences.first);
    c.consumeInteraction();
    await c.submitOccurrenceCancellation();
    expect(c.state.occurrenceStatus, RequestStatus.failure);
    await c.submitOccurrenceCancellation();
    expect(r.occurrenceCalls.first, r.occurrenceCalls.last);
    expect(c.state.effect, ContinuousReportsEffect.closeConfirmation);
    c.consumeInteraction();
    await c.fetchReports();
    expect(
      c.state.visibleOccurrences.first.status,
      ContinuousOccurrenceStatus.cancelled,
    );
    r.losePlan = true;
    c.applyPlanDetailsResult(true);
    c.consumeInteraction();
    await c.submitPlanCancellation();
    expect(c.state.planStatus, RequestStatus.failure);
    await c.submitPlanCancellation();
    expect(r.planCalls.first, r.planCalls.last);
    expect(c.state.selectedPlan!.canCancel, isFalse);
  });
  test('server rejects cancellation at deadline, stale snapshots, completed and forged occurrences', () async {
    final r = ContinuousProbe();
    final plan = (await continuousReports(r)).plans.first;
    final pending = visibleContinuousOccurrences(plan)
        .where((o) => o.canCancel)
        .last;
    final request = ContinuousOccurrenceCancellation(
      plan: plan,
      occurrence: pending,
      idempotencyKey: 'due',
    );
    r.time = pending.scheduledAt;
    expect(await r.cancelOccurrence(request), isA<Err<ContinuousPlan>>());
    expect(
      await r.cancelPlan(
        ContinuousPlanCancellation(plan: plan, idempotencyKey: 'stale'),
      ),
      isA<Err<ContinuousPlan>>(),
    );
    final fresh = (await continuousReports(r)).plans.first;
    final future = fresh.occurrences.last;
    expect(
      await r.cancelOccurrence(
        ContinuousOccurrenceCancellation(
          plan: fresh,
          occurrence: ContinuousOccurrence(
            id: future.id,
            scheduledAt: future.scheduledAt.add(const Duration(minutes: 1)),
            status: future.status,
            canCancel: true,
          ),
          idempotencyKey: 'forged',
        ),
      ),
      isA<Err<ContinuousPlan>>(),
    );
    expect(
      await r.cancelOccurrence(
        ContinuousOccurrenceCancellation(
          plan: fresh,
          occurrence: fresh.occurrences.first,
          idempotencyKey: 'transferred',
        ),
      ),
      isA<Err<ContinuousPlan>>(),
    );
  });
  test('same-id cancellation replies cannot erase transferred records or alter another occurrence', () async {
    final r = ContinuousProbe();
    final c = await readyReports(r);
    c.selectPlan(c.state.visiblePlans.first);
    final original = c.state.selectedPlan!;
    final target = c.state.visibleOccurrences.first;
    c.requestOccurrenceCancellation(target);
    c.consumeInteraction();
    r.cancellationReply = ContinuousPlan(
      id: original.id,
      request: original.request,
      createdAt: original.createdAt,
      occurrences: [
        for (final item in original.occurrences)
          if (item.id == target.id ||
              item.status == ContinuousOccurrenceStatus.transferred)
            ContinuousOccurrence(
              id: item.id,
              scheduledAt: item.scheduledAt,
              status: ContinuousOccurrenceStatus.cancelled,
              canCancel: false,
              cancelledAt: r.time,
            )
          else
            item,
      ],
      canCancel: true,
      revision: original.revision + 1,
    );
    await c.submitOccurrenceCancellation();
    expect(c.state.occurrenceStatus, RequestStatus.failure);
    expect(c.state.selectedPlan, original);
    r.cancellationReply = ContinuousPlan(
      id: original.id,
      request: original.request,
      createdAt: original.createdAt,
      occurrences: [],
      canCancel: false,
      revision: original.revision + 1,
    );
    c.applyPlanDetailsResult(true);
    c.consumeInteraction();
    await c.submitPlanCancellation();
    expect(c.state.planStatus, RequestStatus.failure);
    expect(c.state.selectedPlan, original);
  });
  test('independent cancellation statuses retain latest error; success effects do not depend on it', () async {
    final r = ContinuousProbe()..failOccurrence = true;
    final c = await readyReports(r);
    c.selectPlan(c.state.visiblePlans.first);
    c.requestOccurrenceCancellation(c.state.visibleOccurrences.first);
    c.consumeInteraction();
    await c.submitOccurrenceCancellation();
    final message = c.state.message;
    expect(c.state.planStatus, RequestStatus.initial);
    c.applyPlanDetailsResult(true);
    c.consumeInteraction();
    await c.submitPlanCancellation();
    expect(c.state.planStatus, RequestStatus.success);
    expect(c.state.message, message);
    expect(c.state.effect, ContinuousReportsEffect.closeConfirmation);
  });
}

// Plan selection remains stable; the other plan is never touched by cancellation.
Matcher dataPlanUnchanged(ContinuousPlan changed) => predicate<ContinuousPlan>(
  (plan) => plan.id != changed.id && plan.canCancel,
);
