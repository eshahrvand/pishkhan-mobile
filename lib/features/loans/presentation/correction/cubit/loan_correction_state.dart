part of 'loan_correction_cubit.dart';

enum LoanCorrectionEffect {
  details,
  terms,
  termsUnavailable,
  help,
  unavailable,
  receipt,
  blocked,
  copyTracking,
  confirmExit,
  back,
  home,
  reports,
  activeRequest,
}

enum LoanCorrectionResultAction { back, reports, activeRequest }

@Freezed(toStringOverride: false)
abstract class LoanCorrectionState with _$LoanCorrectionState {
  const factory LoanCorrectionState.initial({
    @Default(RequestStatus.initial) RequestStatus catalogStatus,
    @Default(RequestStatus.initial) RequestStatus submissionStatus,
    LoanCorrectionCatalog? catalog,
    @Default([]) List<CorrectablePayment> selectedPayments,
    @Default(false) bool termsAccepted,
    @Default(false) bool canSubmit,
    @Default(false) bool showFooter,
    LoanCorrectionRequest? request,
    CorrectablePayment? detailsPayment,
    LoanCorrectionReceipt? receipt,
    String? activeRequestNumber,
    LoanCorrectionEffect? effect,
    Failure? failure,
    String? message,
  }) = _LoanCorrectionState;
}
