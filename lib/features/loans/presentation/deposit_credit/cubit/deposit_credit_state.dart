part of 'deposit_credit_cubit.dart';

enum DepositCreditStep { destination, sources, review }

enum DepositCreditEffect {
  sources,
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

enum DepositCreditReceiptAction { back, reports }

@Freezed(toStringOverride: false)
abstract class DepositCreditState with _$DepositCreditState {
  const factory DepositCreditState.initial({
    @Default(RequestStatus.initial) RequestStatus catalogStatus,
    @Default(RequestStatus.initial) RequestStatus submissionStatus,
    DepositCreditCatalog? catalog,
    @Default(DepositCreditStep.destination) DepositCreditStep step,
    CreditDeposit? destination,
    @Default(<CreditDeposit>[]) List<CreditDeposit> sourceDeposits,
    @Default(<DepositCreditAllocation>[])
    List<DepositCreditAllocation> allocations,
    @Default(0) int totalRial,
    @Default(false) bool allSourcesSelected,
    @Default(false) bool canContinue,
    @Default(false) bool termsAccepted,
    @Default(false) bool canSubmit,
    @Default('') String description,
    DepositCreditRequest? request,
    DepositCreditReceipt? receipt,
    Failure? failure,
    String? message,
    DepositCreditEffect? effect,
  }) = _DepositCreditState;
}
