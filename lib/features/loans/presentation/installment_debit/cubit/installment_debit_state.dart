part of 'installment_debit_cubit.dart';

enum DebitStep { overview, details, edit, add }

enum DebitEffect {
  deletePayer,
  discard,
  receipt,
  copyTracking,
  terms,
  termsUnavailable,
  invalidMove,
  unavailable,
  back,
  reports,
}

enum DebitReceiptAction { back, reports }

@Freezed(toStringOverride: false)
abstract class InstallmentDebitState with _$InstallmentDebitState {
  const factory InstallmentDebitState.initial({
    @Default(RequestStatus.initial) RequestStatus catalogStatus,
    @Default(RequestStatus.initial) RequestStatus inquiryStatus,
    @Default(RequestStatus.initial) RequestStatus priorityStatus,
    @Default(RequestStatus.initial) RequestStatus backingStatus,
    @Default(DebitStep.overview) DebitStep step,
    @Default(DebitTab.myLoans) DebitTab tab,
    DebitCatalog? catalog,
    @Default(<DebitLoanSummary>[]) List<DebitLoanSummary> visibleLoans,
    DebitLoan? selectedLoan,
    @Default(<DebitPayerView>[]) List<DebitPayerView> payerViews,
    @Default(<DebitPayerView>[]) List<DebitPayerView> draft,
    @Default(false) bool hasPriorityChanges,
    DebitPayer? deletingPayer,
    @Default(false) bool termsAccepted,
    @Default(false) bool canSubmit,
    @Default('') String loanNumber,
    @Default('') String nationalId,
    @Default(false) bool isLoanNumberValid,
    @Default(false) bool isLoanNumberError,
    @Default(false) bool isNationalIdValid,
    @Default(false) bool isNationalIdError,
    @Default(false) bool canInquire,
    DebitBackingInquiry? inquiry,
    @Default(false) bool requiresNewInquiry,
    DebitDeposit? firstDeposit,
    DebitDepositChoice? secondChoice,
    @Default(<DebitDepositChoice>[]) List<DebitDepositChoice> secondChoices,
    DebitPriorityRequest? priorityRequest,
    DebitBackingRequest? backingRequest,
    DebitReceipt? receipt,
    Failure? failure,
    String? message,
    DebitEffect? effect,
  }) = _InstallmentDebitState;
}
