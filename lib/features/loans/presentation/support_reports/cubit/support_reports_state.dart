part of 'support_reports_cubit.dart';

enum SupportReportsEffect {
  confirmation,
  closeConfirmation,
  help,
  unavailable,
  back,
}

@Freezed(toStringOverride: false)
abstract class SupportReportsState with _$SupportReportsState {
  const factory SupportReportsState.initial({
    @Default(RequestStatus.initial) RequestStatus catalogStatus,
    @Default(RequestStatus.initial) RequestStatus returnStatus,
    @Default(SupportReportDirection.received) SupportReportDirection tab,
    SupportReportCatalog? catalog,
    @Default(<SupportReport>[]) List<SupportReport> visibleReports,
    SupportReport? selectedReport,
    SupportReturnRequest? returnRequest,
    @Default(false) bool canConfirmReturn,
    Failure? failure,
    String? message,
    SupportReportsEffect? effect,
  }) = _SupportReportsState;
}
