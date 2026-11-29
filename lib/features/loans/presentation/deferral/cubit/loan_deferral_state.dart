part of 'loan_deferral_cubit.dart';

enum LoanDeferralEffect {
  details,
  confirmation,
  receipt,
  terms,
  termsUnavailable,
  help,
  unavailable,
  copyTracking,
  confirmExit,
  back,
  home,
  reports,
}

enum LoanDeferralReceiptAction { back, reports }

@Freezed(toStringOverride: false)
abstract class LoanDeferralState with _$LoanDeferralState {
  const factory LoanDeferralState.initial({
    @Default(RequestStatus.initial) RequestStatus catalogStatus,
    @Default(RequestStatus.initial) RequestStatus submissionStatus,
    LoanDeferralCatalog? catalog,
    LoanDetails? loan,
    LoanDetails? detailsLoan,
    @Default(false) bool termsAccepted,
    @Default(false) bool canSubmit,
    LoanDeferralRequest? confirmedRequest,
    LoanDeferralReceipt? receipt,
    LoanDeferralEffect? effect,
    Failure? failure,
    String? message,
  }) = _LoanDeferralState;
}
