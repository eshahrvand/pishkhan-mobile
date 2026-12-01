part of 'continuous_support_reports_cubit.dart';

enum ContinuousReportsEffect {
  details,
  confirmOccurrence,
  confirmPlan,
  closeConfirmation,
  unavailable,
  back,
}

@Freezed(toStringOverride: false)
abstract class ContinuousSupportReportsState
    with _$ContinuousSupportReportsState {
  const factory ContinuousSupportReportsState.initial({
    @Default(RequestStatus.initial) RequestStatus catalogStatus,
    @Default(RequestStatus.initial) RequestStatus occurrenceStatus,
    @Default(RequestStatus.initial) RequestStatus planStatus,
    ContinuousReportCatalog? catalog,
    @Default(<ContinuousPlan>[]) List<ContinuousPlan> visiblePlans,
    @Default(false) bool showOccurrences,
    ContinuousPlan? selectedPlan,
    @Default(<ContinuousOccurrence>[])
    List<ContinuousOccurrence> visibleOccurrences,
    ContinuousOccurrence? selectedOccurrence,
    @Default(false) bool canConfirmOccurrence,
    @Default(false) bool canConfirmPlan,
    ContinuousOccurrenceCancellation? occurrenceRequest,
    ContinuousPlanCancellation? planRequest,
    Failure? failure,
    String? message,
    ContinuousReportsEffect? effect,
  }) = _ContinuousSupportReportsState;
}
