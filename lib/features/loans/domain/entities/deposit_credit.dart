import 'package:equatable/equatable.dart';

enum CreditDepositType { current, interestFree }

class CreditDeposit extends Equatable {
  const CreditDeposit({
    required this.id,
    required this.number,
    required this.type,
    required this.creditRial,
  });
  final String id;
  final String number;
  final CreditDepositType type;
  final int creditRial;
  @override
  List<Object?> get props => [id, number, type, creditRial];
}

class DepositCreditCatalog extends Equatable {
  DepositCreditCatalog({
    required List<CreditDeposit> deposits,
    required this.consentVersion,
    this.minimumRial = 1000000,
    this.amountStepRial = 1000000,
    this.terms,
  }) : deposits = List.unmodifiable(deposits);
  final List<CreditDeposit> deposits;
  final int minimumRial;
  final int amountStepRial;
  final String consentVersion;
  final String? terms;
  @override
  List<Object?> get props => [
    deposits,
    minimumRial,
    amountStepRial,
    consentVersion,
    terms,
  ];
}

class DepositCreditAllocation extends Equatable {
  const DepositCreditAllocation({
    required this.deposit,
    required this.amountRial,
    required this.position,
  }) : millionTomans = amountRial / 10000000;
  final CreditDeposit deposit;
  final int amountRial;
  final double position;
  final double millionTomans;
  @override
  List<Object?> get props => [deposit, amountRial, position];
}

class DepositCreditRequest extends Equatable {
  DepositCreditRequest({
    required this.destination,
    required List<DepositCreditAllocation> allocations,
    required this.description,
    required this.consentVersion,
    required this.idempotencyKey,
  }) : allocations = List.unmodifiable(allocations);
  final CreditDeposit destination;
  final List<DepositCreditAllocation> allocations;
  final String description;
  final String consentVersion;
  final String idempotencyKey;
  @override
  List<Object?> get props => [
    destination,
    allocations,
    description,
    consentVersion,
    idempotencyKey,
  ];
}

class DepositCreditReceipt extends Equatable {
  const DepositCreditReceipt({
    required this.trackingId,
    required this.createdAt,
  });
  final String trackingId;
  final DateTime createdAt;
  @override
  List<Object?> get props => [trackingId, createdAt];
}

int totalDepositCredit(List<DepositCreditAllocation> allocations) =>
    allocations.fold(0, (total, allocation) => total + allocation.amountRial);

DepositCreditAllocation calculateDepositCreditAllocation(
  CreditDeposit deposit,
  double position,
  DepositCreditCatalog catalog,
) {
  final amount =
      (catalog.minimumRial +
              ((deposit.creditRial - catalog.minimumRial) *
                          position.clamp(0, 1) /
                          catalog.amountStepRial)
                      .round() *
                  catalog.amountStepRial)
          .clamp(catalog.minimumRial, deposit.creditRial);
  return DepositCreditAllocation(
    deposit: deposit,
    amountRial: amount,
    position: deposit.creditRial == catalog.minimumRial
        ? 1
        : (amount - catalog.minimumRial) /
              (deposit.creditRial - catalog.minimumRial),
  );
}
