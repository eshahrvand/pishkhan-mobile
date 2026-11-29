import 'package:equatable/equatable.dart';

class LoanDetails extends Equatable {
  const LoanDetails({
    required this.id,
    required this.number,
    required this.depositNumber,
    required this.totalRial,
    required this.remainingRial,
    required this.installmentRial,
    required this.months,
    required this.receivedAt,
    required this.lastInstallmentAt,
    required this.notYetDueRial,
    required this.overdueRial,
  });
  final String id;
  final String number;
  final String depositNumber;
  final int totalRial;
  final int remainingRial;
  final int installmentRial;
  final int months;
  final DateTime receivedAt;
  final DateTime lastInstallmentAt;
  final int notYetDueRial;
  final int overdueRial;
  @override
  List<Object?> get props => [
    id,
    number,
    depositNumber,
    totalRial,
    remainingRial,
    installmentRial,
    months,
    receivedAt,
    lastInstallmentAt,
    notYetDueRial,
    overdueRial,
  ];
}
