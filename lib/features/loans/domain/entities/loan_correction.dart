import 'package:equatable/equatable.dart';

import 'loan_details.dart';

class CorrectablePayment extends Equatable {
  const CorrectablePayment({
    required this.id,
    required this.loan,
    required this.depositNumber,
    required this.amountRial,
    required this.paidAt,
    required this.isFullyPaid,
    required this.isAdvancePayment,
  });
  final String id;
  final LoanDetails loan;
  final String depositNumber;
  final int amountRial;
  final DateTime paidAt;
  final bool isFullyPaid;
  final bool isAdvancePayment;
  @override
  List<Object?> get props => [
    id,
    loan,
    depositNumber,
    amountRial,
    paidAt,
    isFullyPaid,
    isAdvancePayment,
  ];
}

class LoanCorrectionCatalog extends Equatable {
  LoanCorrectionCatalog({
    required List<CorrectablePayment> payments,
    required this.consentVersion,
    this.terms,
  }) : payments = List.unmodifiable(payments);
  final List<CorrectablePayment> payments;
  final String consentVersion;
  final String? terms;
  @override
  List<Object?> get props => [payments, consentVersion, terms];
}

class LoanCorrectionRequest extends Equatable {
  LoanCorrectionRequest({
    required List<CorrectablePayment> payments,
    required this.consentVersion,
    required this.idempotencyKey,
  }) : payments = List.unmodifiable(payments);
  final List<CorrectablePayment> payments;
  final String consentVersion;
  final String idempotencyKey;
  @override
  List<Object?> get props => [payments, consentVersion, idempotencyKey];
}

sealed class LoanCorrectionOutcome extends Equatable {
  const LoanCorrectionOutcome();
}

class LoanCorrectionReceipt extends LoanCorrectionOutcome {
  const LoanCorrectionReceipt({
    required this.trackingId,
    required this.createdAt,
  });
  final String trackingId;
  final DateTime createdAt;
  @override
  List<Object?> get props => [trackingId, createdAt];
}

class LoanCorrectionBlocked extends LoanCorrectionOutcome {
  const LoanCorrectionBlocked(this.activeRequestNumber);
  final String activeRequestNumber;
  @override
  List<Object?> get props => [activeRequestNumber];
}
