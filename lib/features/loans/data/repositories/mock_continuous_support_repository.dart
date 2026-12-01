import 'package:pishkhan_mobile/core/requests/submitted_request_store.dart';
import 'package:pishkhan_mobile/core/result/failure.dart';
import 'package:pishkhan_mobile/core/result/result.dart';

import '../../domain/entities/continuous_support.dart';
import '../../domain/entities/deposit_credit.dart';
import '../../domain/entities/supporter.dart';
import '../../domain/repositories/continuous_support_repository.dart';
import '../../domain/usecases/continuous_support_rules.dart';

/// Shared demo boundary for registration and reports. No bank transfer is made.
class MockContinuousSupportRepository implements ContinuousSupportRepository {
  MockContinuousSupportRepository(
    this.requests, {
    this.now,
    this.delay = const Duration(milliseconds: 250),
    this.seedReports = true,
  });
  final SubmittedRequestStore requests;
  final DateTime Function()? now;
  final Duration delay;
  final bool seedReports;
  DateTime _time() => (now?.call() ?? DateTime.now()).toUtc();
  int _serial = 623456788, _inquirySerial = 0;
  final Map<String, ContinuousInquiry> _inquiries = {};
  final Map<String, (ContinuousSupportRequest, ContinuousReceipt)> _receipts =
      {};
  final Map<String, (Object, ContinuousPlan)> _cancellations = {};
  List<ContinuousPlan>? _plans;
  static const consentVersion = 'demo-continuous-v1';
  static const deposits = [
    CreditDeposit(
      id: 'continuous-source-1',
      number: '10.10009753.1',
      type: CreditDepositType.interestFree,
      creditRial: 5000000000,
    ),
    CreditDeposit(
      id: 'continuous-source-2',
      number: '10.10009753.2',
      type: CreditDepositType.current,
      creditRial: 3000000000,
    ),
  ];
  static const ordinary = ContinuousRecipient(
    id: 'sasan',
    kind: ContinuousRecipientKind.ordinary,
    number: '10.12345678.8',
    name: 'ساسان پارسی',
    nationalId: '0081234562',
  );
  static const organizations = [
    ContinuousRecipient(
      id: 'mahak',
      kind: ContinuousRecipientKind.organization,
      number: '10.12345678.9',
      name: 'خیریه محک',
    ),
    ContinuousRecipient(
      id: 'family',
      kind: ContinuousRecipientKind.organization,
      number: '10.12345678.3',
      name: 'انجمن حمایت از زنان سرپرست خانواده',
    ),
  ];
  ContinuousCatalog _catalog(DateTime time) => ContinuousCatalog(
    deposits: deposits,
    organizations: organizations,
    bankTime: time,
    consentVersion: consentVersion,
  );
  List<ContinuousOccurrence> _occurrences(
    String id,
    ContinuousSchedule schedule,
    DateTime time,
  ) {
    final result = <ContinuousOccurrence>[];
    for (var index = 0; index < schedule.count; index++) {
      final date = schedule.startsAt.add(
        Duration(days: index * schedule.intervalDays),
      );
      final pending = date.isAfter(time);
      result.add(
        ContinuousOccurrence(
          id: '$id-$index',
          scheduledAt: date,
          status: pending
              ? ContinuousOccurrenceStatus.pending
              : ContinuousOccurrenceStatus.transferred,
          canCancel: pending,
          transferredAt: pending ? null : date,
        ),
      );
    }
    return result;
  }

  List<ContinuousPlan> _seed(DateTime time) => [
    for (var i = 0; i < 2; i++) _seedPlan(i, time),
  ];
  ContinuousPlan _seedPlan(int index, DateTime time) {
    final starts = time.subtract(const Duration(days: 269));
    final schedule = ContinuousSchedule(
      intervalDays: 30,
      count: 12,
      startsAt: starts,
      endsAt: starts.add(const Duration(days: 360)),
    );
    final request = ContinuousSupportRequest(
      source: deposits[index],
      recipient: index == 0 ? ordinary : organizations[1],
      transfer: index == 0
          ? const ContinuousTransfer(
              mode: SupporterTransferMode.amount,
              amountRial: 50000000,
              months: 10,
            )
          : const ContinuousTransfer(mode: SupporterTransferMode.all),
      schedule: schedule,
      smsEnabled: false,
      description: '',
      consentVersion: consentVersion,
      idempotencyKey: 'demo-seed-$index',
    );
    return ContinuousPlan(
      id: 'continuous-demo-$index',
      request: request,
      createdAt: time.subtract(Duration(days: index + 1)),
      occurrences: _occurrences('continuous-demo-$index', schedule, time),
      canCancel: true,
      revision: 1,
    );
  }

  ContinuousPlan _withOccurrences(
    ContinuousPlan plan,
    List<ContinuousOccurrence> occurrences,
  ) => ContinuousPlan(
    id: plan.id,
    request: plan.request,
    createdAt: plan.createdAt,
    occurrences: occurrences,
    canCancel: occurrences.any((item) => item.canCancel),
    revision: plan.revision + 1,
  );
  void _replace(ContinuousPlan plan) {
    _plans = [for (final item in _plans!) item.id == plan.id ? plan : item];
  }

  void _advance(DateTime time) {
    _plans ??= seedReports ? _seed(time) : [];
    for (final plan in [..._plans!]) {
      if (plan.occurrences.any(
        (item) =>
            item.status == ContinuousOccurrenceStatus.pending &&
            !item.scheduledAt.isAfter(time),
      )) {
        _replace(
          _withOccurrences(plan, [
            for (final item in plan.occurrences)
              if (item.status == ContinuousOccurrenceStatus.pending &&
                  !item.scheduledAt.isAfter(time))
                ContinuousOccurrence(
                  id: item.id,
                  scheduledAt: item.scheduledAt,
                  status: ContinuousOccurrenceStatus.transferred,
                  canCancel: false,
                  transferredAt: item.scheduledAt,
                )
              else
                item,
          ]),
        );
      }
    }
  }

  @override
  Future<Result<ContinuousCatalog>> fetchCatalog() async {
    await Future<void>.delayed(delay);
    return Success(_catalog(_time()));
  }

  @override
  Future<Result<ContinuousInquiry>> inquire(
    ContinuousIdentityInput input,
  ) async {
    await Future<void>.delayed(delay);
    if (!deposits.contains(input.source) ||
        input.depositNumber != ordinary.number ||
        input.nationalId != ordinary.nationalId ||
        input.source.number == input.depositNumber) {
      return const Err(DataFailure('continuous.inquiry.unavailable'));
    }
    final data = ContinuousInquiry(
      input: input,
      recipient: ordinary,
      token: 'continuous-inquiry-${++_inquirySerial}',
      expiresAt: _time().add(const Duration(minutes: 10)),
    );
    _inquiries[data.token] = data;
    return Success(data);
  }

  @override
  Future<Result<ContinuousReceipt>> submit(
    ContinuousSupportRequest request,
  ) async {
    await Future<void>.delayed(delay);
    final previous = _receipts[request.idempotencyKey];
    if (previous != null) {
      return previous.$1 == request
          ? Success(previous.$2)
          : const Err(DataFailure('continuous.request.identity_changed'));
    }
    final time = _time();
    _advance(time);
    final catalog = _catalog(time);
    if (!deposits.contains(request.source) ||
        request.recipient.number == request.source.number ||
        request.consentVersion != consentVersion ||
        !continuousTransferValid(request.transfer, catalog) ||
        !continuousScheduleValid(request.schedule, time) ||
        !continuousIntegerValid(
          request.schedule.intervalDays,
          1,
          catalog.maximumIntervalDays,
        ) ||
        !continuousIntegerValid(
          request.schedule.count,
          1,
          catalog.maximumCount,
        ) ||
        request.schedule.endsAt !=
            request.schedule.startsAt.add(
              Duration(
                days: request.schedule.intervalDays * request.schedule.count,
              ),
            )) {
      return const Err(DataFailure('continuous.request.invalid'));
    }
    if (request.recipient.kind == ContinuousRecipientKind.organization) {
      if (!organizations.contains(request.recipient) ||
          request.inquiry != null) {
        return const Err(DataFailure('continuous.request.identity_changed'));
      }
    } else {
      final quote = request.inquiry;
      if (quote == null ||
          _inquiries[quote.token] != quote ||
          !time.isBefore(quote.expiresAt)) {
        return const Err(DataFailure('continuous.inquiry.expired'));
      }
      if (quote.input.source != request.source ||
          quote.recipient != request.recipient) {
        return const Err(DataFailure('continuous.request.identity_changed'));
      }
    }
    if (_plans!.any(
      (plan) =>
          plan.canCancel &&
          plan.request.source == request.source &&
          plan.request.recipient == request.recipient &&
          plan.request.schedule == request.schedule &&
          plan.request.transfer == request.transfer,
    )) {
      return const Err(DataFailure('continuous.request.duplicate'));
    }
    final id = '${++_serial}';
    final plan = ContinuousPlan(
      id: id,
      request: request,
      createdAt: time,
      occurrences: _occurrences(id, request.schedule, time),
      canCancel: true,
      revision: 1,
    );
    _plans = [plan, ..._plans!];
    final receipt = ContinuousReceipt(trackingId: id, plan: plan);
    _receipts[request.idempotencyKey] = (request, receipt);
    requests.record(
      SubmittedRequest(
        trackingId: id,
        serviceId: 'loan-continuous-support',
        referenceNumber: request.recipient.number,
        createdAt: time,
        effectiveAt: time,
      ),
    );
    return Success(receipt);
  }

  @override
  Future<Result<ContinuousReportCatalog>> fetchReports() async {
    await Future<void>.delayed(delay);
    final time = _time();
    _advance(time);
    return Success(
      ContinuousReportCatalog(
        plans: _plans!,
        bankTime: time,
        eligibleSince: time.subtract(const Duration(days: 90)),
      ),
    );
  }

  @override
  Future<Result<ContinuousPlan>> cancelOccurrence(
    ContinuousOccurrenceCancellation request,
  ) async {
    await Future<void>.delayed(delay);
    final previous = _cancellations[request.idempotencyKey];
    if (previous != null) {
      return previous.$1 == request
          ? Success(previous.$2)
          : const Err(DataFailure('continuous.request.identity_changed'));
    }
    final time = _time();
    _advance(time);
    final plan = _plans!
        .where((item) => item.id == request.plan.id)
        .firstOrNull;
    if (plan == null ||
        plan != request.plan ||
        !plan.canCancel ||
        !plan.occurrences.contains(request.occurrence) ||
        !request.occurrence.canCancel ||
        !request.occurrence.scheduledAt.isAfter(time)) {
      return const Err(DataFailure('continuous.cancel.unavailable'));
    }
    final updated = _withOccurrences(plan, [
      for (final item in plan.occurrences)
        item.id == request.occurrence.id ? _cancelled(item, time) : item,
    ]);
    _replace(updated);
    _cancellations[request.idempotencyKey] = (request, updated);
    return Success(updated);
  }

  ContinuousOccurrence _cancelled(ContinuousOccurrence item, DateTime time) =>
      ContinuousOccurrence(
        id: item.id,
        scheduledAt: item.scheduledAt,
        status: ContinuousOccurrenceStatus.cancelled,
        canCancel: false,
        cancelledAt: time,
      );
  @override
  Future<Result<ContinuousPlan>> cancelPlan(
    ContinuousPlanCancellation request,
  ) async {
    await Future<void>.delayed(delay);
    final previous = _cancellations[request.idempotencyKey];
    if (previous != null) {
      return previous.$1 == request
          ? Success(previous.$2)
          : const Err(DataFailure('continuous.request.identity_changed'));
    }
    final time = _time();
    _advance(time);
    final plan = _plans!
        .where((item) => item.id == request.plan.id)
        .firstOrNull;
    if (plan == null || plan != request.plan || !plan.canCancel) {
      return const Err(DataFailure('continuous.cancel.unavailable'));
    }
    final updated = _withOccurrences(plan, [
      for (final item in plan.occurrences)
        item.canCancel && item.scheduledAt.isAfter(time)
            ? _cancelled(item, time)
            : item,
    ]);
    _replace(updated);
    _cancellations[request.idempotencyKey] = (request, updated);
    return Success(updated);
  }
}
