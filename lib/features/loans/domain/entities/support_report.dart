import 'package:equatable/equatable.dart';

enum SupportReportDirection { received, sent }

enum SupportReportStatus { active, returned }

class SupportReport extends Equatable {
  const SupportReport({
    required this.id,
    required this.direction,
    required this.counterpartyName,
    required this.myDeposit,
    required this.otherDeposit,
    required this.amountRial,
    required this.months,
    required this.transferredAt,
    required this.status,
    required this.canReturn,
  });
  final String id;
  final SupportReportDirection direction;
  final String counterpartyName;
  final String myDeposit;
  final String otherDeposit;
  final int amountRial;
  final int months;
  final DateTime transferredAt;
  final SupportReportStatus status;
  // Bank-authoritative permission: active credit may still be unavailable.
  final bool canReturn;
  @override
  bool get stringify => false;
  @override
  List<Object?> get props => [
    id,
    direction,
    counterpartyName,
    myDeposit,
    otherDeposit,
    amountRial,
    months,
    transferredAt,
    status,
    canReturn,
  ];
}

class SupportReportCatalog extends Equatable {
  SupportReportCatalog({
    required List<SupportReport> reports,
    required this.bankTime,
    required this.eligibleSince,
    required this.eligibleUntil,
  }) : reports = List.unmodifiable(reports);
  final List<SupportReport> reports;
  final DateTime bankTime;
  // Eligibility dates are supplied by the data boundary, not the device clock.
  final DateTime eligibleSince;
  final DateTime eligibleUntil;
  @override
  List<Object?> get props => [reports, bankTime, eligibleSince, eligibleUntil];
}

class SupportReturnRequest extends Equatable {
  const SupportReturnRequest({
    required this.report,
    required this.idempotencyKey,
  });
  final SupportReport report;
  final String idempotencyKey;
  @override
  bool get stringify => false;
  @override
  List<Object?> get props => [report, idempotencyKey];
}

bool isSupportWithinWindow(
  SupportReport report,
  SupportReportCatalog catalog,
) =>
    !report.transferredAt.isBefore(catalog.eligibleSince) &&
    !report.transferredAt.isAfter(catalog.eligibleUntil);
List<SupportReport> visibleSupportReports(
  SupportReportCatalog catalog,
  SupportReportDirection direction,
) => List.unmodifiable(
  catalog.reports
      .where(
        (report) =>
            report.direction == direction &&
            isSupportWithinWindow(report, catalog),
      )
      .toList()
    ..sort((a, b) => b.transferredAt.compareTo(a.transferredAt)),
);
SupportReportCatalog replaceSupportReport(
  SupportReportCatalog catalog,
  SupportReport report,
) => SupportReportCatalog(
  reports: [
    for (final item in catalog.reports) item.id == report.id ? report : item,
  ],
  bankTime: catalog.bankTime,
  eligibleSince: catalog.eligibleSince,
  eligibleUntil: catalog.eligibleUntil,
);
