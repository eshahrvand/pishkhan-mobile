import '../../domain/entities/loan_details.dart';

List<LoanDetails> mockLoanDetails(int loanCount) => List.generate(
  loanCount,
  (index) => LoanDetails(
    id: 'demo-deferral-${index + 1}',
    number: '10-122-12345678-${index + 1}',
    depositNumber: '10-12001234-1',
    totalRial: 500000000,
    remainingRial: 500000000,
    installmentRial: 50000000,
    months: 10,
    receivedAt: DateTime.utc(2026, 1, 7),
    lastInstallmentAt: DateTime.utc(2026, 11, 8),
    notYetDueRial: 500000000,
    overdueRial: 500000000,
  ),
);
