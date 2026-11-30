import 'package:equatable/equatable.dart';

import 'deposit_credit.dart';

enum SupporterTransferMode { amount, all }

class SupporterCatalog extends Equatable {
  SupporterCatalog({
    required List<CreditDeposit> deposits,
    this.minimumRial = 1000000,
    this.amountStepRial = 1000000,
    this.minimumMonths = 1,
    this.maximumMonths = 60,
    required this.consentVersion,
    this.terms,
  }) : deposits = List.unmodifiable(deposits);
  final List<CreditDeposit> deposits;
  final int minimumRial;
  final int amountStepRial;
  final int minimumMonths;
  final int maximumMonths;
  final String consentVersion;
  final String? terms;
  @override
  List<Object?> get props => [
    deposits,
    minimumRial,
    amountStepRial,
    minimumMonths,
    maximumMonths,
    consentVersion,
    terms,
  ];
}

class SupporterIdentityInput extends Equatable {
  const SupporterIdentityInput({
    required this.depositNumber,
    required this.nationalId,
  });
  final String depositNumber;
  final String nationalId;
  @override
  bool get stringify => false;
  @override
  List<Object?> get props => [depositNumber, nationalId];
}

class SupporterIdentity extends Equatable {
  const SupporterIdentity({
    required this.depositNumber,
    required this.nationalId,
    required this.name,
  });
  final String depositNumber;
  final String nationalId;
  final String name;
  @override
  bool get stringify => false;
  @override
  List<Object?> get props => [depositNumber, nationalId, name];
}

class SupporterRecipient extends Equatable {
  const SupporterRecipient({
    required this.identity,
    required this.amountRial,
    required this.months,
    this.mode = SupporterTransferMode.amount,
  });
  final SupporterIdentity identity;
  final int amountRial;
  final int months;
  final SupporterTransferMode mode;
  @override
  bool get stringify => false;
  @override
  List<Object?> get props => [identity, amountRial, months, mode];
}

class SupporterPeriodTotal extends Equatable {
  const SupporterPeriodTotal(this.months, this.amountRial);
  final int months;
  final int amountRial;
  @override
  List<Object?> get props => [months, amountRial];
}

class SupporterRequest extends Equatable {
  SupporterRequest({
    required this.source,
    required List<SupporterRecipient> recipients,
    required this.description,
    required this.consentVersion,
    required this.idempotencyKey,
  }) : recipients = List.unmodifiable(recipients);
  final CreditDeposit source;
  final List<SupporterRecipient> recipients;
  final String description;
  final String consentVersion;
  final String idempotencyKey;
  @override
  bool get stringify => false;
  @override
  List<Object?> get props => [
    source,
    recipients,
    description,
    consentVersion,
    idempotencyKey,
  ];
}

class SupporterReceipt extends Equatable {
  const SupporterReceipt({required this.trackingId, required this.createdAt});
  final String trackingId;
  final DateTime createdAt;
  @override
  List<Object?> get props => [trackingId, createdAt];
}

sealed class SupporterImportOutcome {
  const SupporterImportOutcome();
}

class SupporterImported extends SupporterImportOutcome {
  SupporterImported(List<SupporterRecipient> recipients)
    : recipients = List.unmodifiable(recipients);
  final List<SupporterRecipient> recipients;
}

class SupporterImportOverLimit extends SupporterImportOutcome {
  const SupporterImportOverLimit();
}

// Owner decision, 2026-11-30: until a bank conversion contract is supplied,
// consumed/remaining credit is the sum of amounts, regardless of duration.
int totalSupporterCredit(List<SupporterRecipient> recipients) =>
    recipients.fold(0, (sum, recipient) => sum + recipient.amountRial);

List<SupporterPeriodTotal> supporterPeriodTotals(
  List<SupporterRecipient> recipients,
) {
  final grouped = <int, int>{};
  for (final recipient in recipients) {
    grouped.update(
      recipient.months,
      (amount) => amount + recipient.amountRial,
      ifAbsent: () => recipient.amountRial,
    );
  }
  return [
    for (final months in grouped.keys.toList()..sort())
      SupporterPeriodTotal(months, grouped[months]!),
  ];
}

int calculateSupporterAmount(
  double position,
  int maximum,
  SupporterCatalog catalog,
) =>
    (catalog.minimumRial +
            ((maximum - catalog.minimumRial) *
                        position.clamp(0, 1) /
                        catalog.amountStepRial)
                    .round() *
                catalog.amountStepRial)
        .clamp(catalog.minimumRial, maximum);
double supporterAmountPosition(
  int amount,
  int maximum,
  SupporterCatalog catalog,
) => maximum <= catalog.minimumRial
    ? 1
    : ((amount - catalog.minimumRial) / (maximum - catalog.minimumRial)).clamp(
        0,
        1,
      );
int calculateSupporterMonths(double position, SupporterCatalog catalog) =>
    catalog.minimumMonths +
    ((catalog.maximumMonths - catalog.minimumMonths) * position.clamp(0, 1))
        .round();
double supporterMonthsPosition(int months, SupporterCatalog catalog) =>
    (months - catalog.minimumMonths) /
    (catalog.maximumMonths - catalog.minimumMonths);
String normalizeSupporterDigits(String value) =>
    value.trim().split('').map((char) {
      final code = char.codeUnitAt(0);
      return code >= 0x06f0 && code <= 0x06f9
          ? '${code - 0x06f0}'
          : code >= 0x0660 && code <= 0x0669
          ? '${code - 0x0660}'
          : char;
    }).join();
bool isSupporterDepositValid(String value) =>
    RegExp(r'^[0-9]{1,3}\.[0-9]{4,12}\.[0-9]{1,3}$').hasMatch(value);
