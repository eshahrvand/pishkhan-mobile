import 'package:pishkhan_mobile/features/loans/domain/entities/loan_details.dart';
import 'package:equatable/equatable.dart';

class LoanDeferralCatalog extends Equatable {
  LoanDeferralCatalog({
    required List<LoanDetails> loans,
    required this.borrowerName,
    required this.nationalId,
    required this.consentVersion,
    this.maximumInstallments = 60,
    this.terms,
  }) : loans = List.unmodifiable(loans);
  final List<LoanDetails> loans;
  final String borrowerName;
  final String nationalId;
  final String consentVersion;
  final int maximumInstallments;
  final String? terms;
  @override
  List<Object?> get props => [
    loans,
    borrowerName,
    nationalId,
    consentVersion,
    maximumInstallments,
    terms,
  ];
}

class LoanDeferralRequest extends Equatable {
  const LoanDeferralRequest({
    required this.loan,
    required this.consentVersion,
    required this.maximumInstallments,
    required this.idempotencyKey,
  });
  final LoanDetails loan;
  final String consentVersion;
  final int maximumInstallments;
  final String idempotencyKey;
  @override
  List<Object?> get props => [
    loan,
    consentVersion,
    maximumInstallments,
    idempotencyKey,
  ];
}

class LoanDeferralReceipt extends Equatable {
  const LoanDeferralReceipt({
    required this.trackingId,
    required this.loanNumber,
    required this.createdAt,
  });
  final String trackingId;
  final String loanNumber;
  final DateTime createdAt;
  @override
  List<Object?> get props => [trackingId, loanNumber, createdAt];
}
