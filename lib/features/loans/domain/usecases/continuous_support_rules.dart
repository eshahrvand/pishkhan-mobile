import '../entities/continuous_support.dart';
import '../entities/supporter.dart';

const continuousBankOffset = Duration(hours: 3, minutes: 30);
DateTime continuousBankDate(DateTime time) {
  final local = time.toUtc().add(continuousBankOffset);
  return DateTime.utc(local.year, local.month, local.day);
}

int? continuousInteger(String value) =>
    RegExp(r'^\d+$').hasMatch(value) ? int.tryParse(value) : null;
int? continuousAmount(String value) =>
    continuousInteger(value.replaceAll(',', '').replaceAll('٬', ''));
bool continuousIntegerValid(int? value, int minimum, int maximum) =>
    value != null && value >= minimum && value <= maximum;
int? continuousTimeMinutes(String input) {
  if (!RegExp(r'^\d{2}:\d{2}$').hasMatch(input)) {
    return null;
  }
  final parts = input.split(':').map(int.parse).toList();
  return parts[0] < 24 && parts[1] < 60 ? parts[0] * 60 + parts[1] : null;
}

DateTime continuousStart(DateTime date, int minutes) =>
    date.add(Duration(minutes: minutes)).subtract(continuousBankOffset);
ContinuousSchedule? continuousSchedule({
  required DateTime? date,
  required int? minutes,
  required int? interval,
  required int? count,
}) {
  if (date == null ||
      minutes == null ||
      interval == null ||
      count == null ||
      interval < 1 ||
      count < 1) {
    return null;
  }
  final starts = continuousStart(date, minutes);
  // Figma: 1405/09/01 + 12 × 30 days = 1406/08/26.
  return ContinuousSchedule(
    intervalDays: interval,
    count: count,
    startsAt: starts,
    endsAt: starts.add(Duration(days: interval * count)),
  );
}

bool continuousScheduleValid(ContinuousSchedule? schedule, DateTime bankTime) =>
    schedule != null && schedule.startsAt.isAfter(bankTime);
bool continuousTransferValid(
  ContinuousTransfer transfer,
  ContinuousCatalog catalog,
) => transfer.mode == SupporterTransferMode.all
    ? transfer.amountRial == null && transfer.months == null
    : continuousIntegerValid(
            transfer.amountRial,
            catalog.minimumRial,
            catalog.maximumRial,
          ) &&
          continuousIntegerValid(transfer.months, 1, catalog.maximumMonths);
List<ContinuousPlan> visibleContinuousPlans(ContinuousReportCatalog catalog) =>
    [
      ...catalog.plans.where(
        (plan) =>
            !plan.createdAt.isBefore(catalog.eligibleSince) &&
            !plan.createdAt.isAfter(catalog.bankTime),
      ),
    ]..sort((a, b) => b.createdAt.compareTo(a.createdAt));
List<ContinuousOccurrence> visibleContinuousOccurrences(ContinuousPlan plan) =>
    [...plan.occurrences]
      ..sort((a, b) => b.scheduledAt.compareTo(a.scheduledAt));
ContinuousReportCatalog replaceContinuousPlan(
  ContinuousReportCatalog catalog,
  ContinuousPlan plan,
) => ContinuousReportCatalog(
  plans: [for (final item in catalog.plans) item.id == plan.id ? plan : item],
  bankTime: catalog.bankTime,
  eligibleSince: catalog.eligibleSince,
);
bool sameContinuousPlanIdentity(
  ContinuousPlan result,
  ContinuousPlan requested,
) =>
    result.id == requested.id &&
    result.request == requested.request &&
    result.createdAt == requested.createdAt;

// Cancellation responses may only change the authorized occurrences. Past
// transfers and unrelated entries must not be rewritten by a response.
bool validContinuousOccurrenceCancellation(
  ContinuousPlan result,
  ContinuousOccurrenceCancellation request,
) =>
    sameContinuousPlanIdentity(result, request.plan) &&
    result.revision > request.plan.revision &&
    result.occurrences.length == request.plan.occurrences.length &&
    result.occurrences.every((item) {
      final original = request.plan.occurrences
          .where((old) => old.id == item.id)
          .firstOrNull;
      return original != null &&
          (item.id == request.occurrence.id
              ? _isCancelledOccurrence(item, original)
              : item == original);
    }) &&
    result.occurrences.map((item) => item.id).toSet().length ==
        result.occurrences.length &&
    result.canCancel == result.occurrences.any((item) => item.canCancel);

bool validContinuousPlanCancellation(
  ContinuousPlan result,
  ContinuousPlanCancellation request,
) =>
    sameContinuousPlanIdentity(result, request.plan) &&
    result.revision > request.plan.revision &&
    !result.canCancel &&
    result.occurrences.length == request.plan.occurrences.length &&
    result.occurrences.every((item) {
      final original = request.plan.occurrences
          .where((old) => old.id == item.id)
          .firstOrNull;
      return original != null &&
          (original.canCancel
              ? _isCancelledOccurrence(item, original)
              : item == original);
    }) &&
    result.occurrences.map((item) => item.id).toSet().length ==
        result.occurrences.length;

bool _isCancelledOccurrence(
  ContinuousOccurrence result,
  ContinuousOccurrence original,
) =>
    result.scheduledAt == original.scheduledAt &&
    result.status == ContinuousOccurrenceStatus.cancelled &&
    !result.canCancel &&
    result.cancelledAt != null &&
    result.transferredAt == original.transferredAt;
