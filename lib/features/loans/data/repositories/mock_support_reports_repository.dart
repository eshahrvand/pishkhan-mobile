import 'package:pishkhan_mobile/core/result/failure.dart';
import 'package:pishkhan_mobile/core/result/result.dart';

import '../../domain/entities/support_report.dart';
import '../../domain/repositories/support_reports_repository.dart';

/// In-memory reports of completed demo transfers. Does not move bank credit or
/// turn an unapproved Supporter request into a completed transfer.
class MockSupportReportsRepository implements SupportReportsRepository {
  MockSupportReportsRepository({
    this.delay = const Duration(milliseconds: 250),
    this.now,
  });
  final Duration delay;
  final DateTime Function()? now;
  List<SupportReport>? _reports;
  final Map<String, (SupportReturnRequest, SupportReport)> _returns = {};
  SupportReportCatalog _catalog(DateTime bankTime) => SupportReportCatalog(
    reports: _reports!,
    bankTime: bankTime,
    // Demo-only 90-day approximation; production must supply the bank's exact
    // three-month calendar window. Domain consumes these authoritative bounds.
    eligibleSince: bankTime.subtract(const Duration(days: 90)),
    eligibleUntil: bankTime.subtract(const Duration(hours: 3)),
  );
  List<SupportReport> _seed(DateTime time) => [
    SupportReport(
      id: 'received-ali',
      direction: SupportReportDirection.received,
      counterpartyName: 'علی راد',
      myDeposit: '10.12345678.1',
      otherDeposit: '10.87654321.4',
      amountRial: 50000000,
      months: 10,
      transferredAt: time.subtract(const Duration(days: 1)),
      status: SupportReportStatus.active,
      canReturn: true,
    ),
    SupportReport(
      id: 'received-sara',
      direction: SupportReportDirection.received,
      counterpartyName: 'سارا قربانی',
      myDeposit: '10.12345678.1',
      otherDeposit: '10.87654321.5',
      amountRial: 50000000,
      months: 10,
      transferredAt: time.subtract(const Duration(days: 2)),
      status: SupportReportStatus.active,
      canReturn: true,
    ),
    SupportReport(
      id: 'sent-ali',
      direction: SupportReportDirection.sent,
      counterpartyName: 'علی راد',
      myDeposit: '10.12345678.1',
      otherDeposit: '10.87654321.4',
      amountRial: 50000000,
      months: 10,
      transferredAt: time.subtract(const Duration(days: 1)),
      status: SupportReportStatus.returned,
      canReturn: false,
    ),
    SupportReport(
      id: 'sent-sara',
      direction: SupportReportDirection.sent,
      counterpartyName: 'سارا قربانی',
      myDeposit: '10.12345678.1',
      otherDeposit: '10.87654321.5',
      amountRial: 50000000,
      months: 10,
      transferredAt: time.subtract(const Duration(days: 2)),
      status: SupportReportStatus.active,
      canReturn: false,
    ),
  ];
  @override
  Future<Result<SupportReportCatalog>> fetchReports() async {
    await Future<void>.delayed(delay);
    final time = (now?.call() ?? DateTime.now()).toUtc();
    _reports ??= _seed(time);
    return Success(_catalog(time));
  }

  @override
  Future<Result<SupportReport>> returnSupport(
    SupportReturnRequest request,
  ) async {
    await Future<void>.delayed(delay);
    final previous = _returns[request.idempotencyKey];
    if (previous != null) {
      return previous.$1 == request
          ? Success(previous.$2)
          : const Err(DataFailure('support-report.return.identity_changed'));
    }
    final time = (now?.call() ?? DateTime.now()).toUtc();
    _reports ??= _seed(time);
    final report = _reports!
        .where((item) => item.id == request.report.id)
        .firstOrNull;
    if (report == null || report != request.report) {
      return const Err(DataFailure('support-report.return.identity_changed'));
    }
    if (report.direction != SupportReportDirection.received ||
        !report.canReturn ||
        report.status != SupportReportStatus.active ||
        !isSupportWithinWindow(report, _catalog(time))) {
      return const Err(DataFailure('support-report.return.unavailable'));
    }
    final returned = SupportReport(
      id: report.id,
      direction: report.direction,
      counterpartyName: report.counterpartyName,
      myDeposit: report.myDeposit,
      otherDeposit: report.otherDeposit,
      amountRial: report.amountRial,
      months: report.months,
      transferredAt: report.transferredAt,
      status: SupportReportStatus.returned,
      canReturn: false,
    );
    _reports = [
      for (final item in _reports!) item.id == report.id ? returned : item,
    ];
    _returns[request.idempotencyKey] = (request, returned);
    return Success(returned);
  }
}
