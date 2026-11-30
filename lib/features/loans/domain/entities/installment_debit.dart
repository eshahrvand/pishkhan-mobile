import 'package:equatable/equatable.dart';

enum DebitTab { myLoans, othersLoans }

enum DebitDepositKind { current, interestFree }

enum DebitOperation { priority, addBacking }

class DebitDeposit extends Equatable {
  const DebitDeposit({required this.number, required this.kind});
  final String number;
  final DebitDepositKind kind;
  @override
  List<Object?> get props => [number, kind];
}

class DebitPayer extends Equatable {
  DebitPayer({
    required this.id,
    required this.name,
    required this.isMine,
    required this.isBorrower,
    required List<DebitDeposit> deposits,
  }) : deposits = List.unmodifiable(deposits);
  final String id;
  final String name;
  final bool isMine;
  final bool isBorrower;
  final List<DebitDeposit> deposits;
  @override
  bool get stringify => false;
  @override
  List<Object?> get props => [id, name, isMine, isBorrower, deposits];
}

class DebitPendingPriority extends Equatable {
  DebitPendingPriority({
    required List<String> orderedIds,
    required this.effectiveAt,
  }) : orderedIds = List.unmodifiable(orderedIds);
  final List<String> orderedIds;
  final DateTime effectiveAt;
  @override
  List<Object?> get props => [orderedIds, effectiveAt];
}

class DebitLoan extends Equatable {
  DebitLoan({
    required this.id,
    required this.number,
    required this.borrowerName,
    required this.isMine,
    required this.remainingInstallments,
    required this.installmentRial,
    required List<DebitPayer> payers,
    required this.revision,
    this.canEditPriority = true,
    this.pendingPriority,
  }) : payers = List.unmodifiable(payers);
  final String id;
  final String number;
  final String borrowerName;
  final bool isMine;
  final int remainingInstallments;
  final int installmentRial;
  final int revision;
  final bool canEditPriority;
  final List<DebitPayer> payers;
  final DebitPendingPriority? pendingPriority;
  @override
  bool get stringify => false;
  @override
  List<Object?> get props => [
    id,
    number,
    borrowerName,
    isMine,
    remainingInstallments,
    installmentRial,
    revision,
    canEditPriority,
    payers,
    pendingPriority,
  ];
}

class DebitCatalog extends Equatable {
  DebitCatalog({
    required List<DebitLoan> loans,
    required this.bankTime,
    required this.consentVersion,
    this.terms,
  }) : loans = List.unmodifiable(loans);
  final List<DebitLoan> loans;
  final DateTime bankTime;
  final String consentVersion;
  final String? terms;
  @override
  List<Object?> get props => [loans, bankTime, consentVersion, terms];
}

class DebitPayerView extends Equatable {
  const DebitPayerView({
    required this.payer,
    required this.priority,
    required this.pendingRemoval,
    required this.canMove,
    required this.canRemove,
  });
  final DebitPayer payer;
  final int? priority;
  final bool pendingRemoval;
  final bool canMove;
  final bool canRemove;
  @override
  List<Object?> get props => [
    payer,
    priority,
    pendingRemoval,
    canMove,
    canRemove,
  ];
}

class DebitInquiryInput extends Equatable {
  const DebitInquiryInput({required this.loanNumber, required this.nationalId});
  final String loanNumber;
  final String nationalId;
  @override
  bool get stringify => false;
  @override
  List<Object?> get props => [loanNumber, nationalId];
}

class DebitBackingInquiry extends Equatable {
  DebitBackingInquiry({
    required this.input,
    required this.loan,
    required List<DebitDeposit> eligibleDeposits,
    required this.token,
    required this.expiresAt,
  }) : eligibleDeposits = List.unmodifiable(eligibleDeposits);
  final DebitInquiryInput input;
  final DebitLoan loan;
  final List<DebitDeposit> eligibleDeposits;
  final String token;
  final DateTime expiresAt;
  @override
  bool get stringify => false;
  @override
  List<Object?> get props => [input, loan, eligibleDeposits, token, expiresAt];
}

class DebitDepositChoice extends Equatable {
  const DebitDepositChoice([this.deposit]);
  final DebitDeposit? deposit;
  @override
  List<Object?> get props => [deposit];
}

class DebitPriorityRequest extends Equatable {
  DebitPriorityRequest({
    required this.loan,
    required List<DebitPayer> orderedPayers,
    required this.consentVersion,
    required this.idempotencyKey,
  }) : orderedPayers = List.unmodifiable(orderedPayers);
  final DebitLoan loan;
  final List<DebitPayer> orderedPayers;
  final String consentVersion;
  final String idempotencyKey;
  @override
  bool get stringify => false;
  @override
  List<Object?> get props => [
    loan,
    orderedPayers,
    consentVersion,
    idempotencyKey,
  ];
}

class DebitBackingRequest extends Equatable {
  const DebitBackingRequest({
    required this.inquiry,
    required this.first,
    this.second,
    required this.consentVersion,
    required this.idempotencyKey,
  });
  final DebitBackingInquiry inquiry;
  final DebitDeposit first;
  final DebitDeposit? second;
  final String consentVersion;
  final String idempotencyKey;
  @override
  bool get stringify => false;
  @override
  List<Object?> get props => [
    inquiry,
    first,
    second,
    consentVersion,
    idempotencyKey,
  ];
}

class DebitReceipt extends Equatable {
  const DebitReceipt({
    required this.trackingId,
    required this.operation,
    required this.loan,
    required this.createdAt,
    required this.effectiveAt,
  });
  final String trackingId;
  final DebitOperation operation;
  final DebitLoan loan;
  final DateTime createdAt;
  final DateTime effectiveAt;
  @override
  List<Object?> get props => [
    trackingId,
    operation,
    loan,
    createdAt,
    effectiveAt,
  ];
}

class DebitLoanSummary extends Equatable {
  DebitLoanSummary({
    required this.loan,
    required this.backingDepositCount,
    required List<DebitDeposit> myDeposits,
  }) : myDeposits = List.unmodifiable(myDeposits);
  final DebitLoan loan;
  final int backingDepositCount;
  final List<DebitDeposit> myDeposits;
  @override
  List<Object?> get props => [loan, backingDepositCount, myDeposits];
}
