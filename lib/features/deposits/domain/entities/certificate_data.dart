import 'package:pishkhan_mobile/core/domain/entities/delivery_address.dart';
import 'package:equatable/equatable.dart';

import 'listed_deposit.dart';
import 'invoice_identity.dart';

typedef CertificateAddress = DeliveryAddress;

enum CertificateCurrency { usd, eur, irr }

class CertificateEmbassy extends Equatable {
  const CertificateEmbassy({required this.id, required this.label});
  final String id, label;
  @override
  List<Object?> get props => [id, label];
}

enum CertificateLanguage { persian, english }

enum StatementTurnover {
  depositsAndWithdrawals,
  deposits,
  withdrawals,
  averageBalance,
}

class CertificateCatalog extends Equatable {
  CertificateCatalog({
    required Iterable<ListedDeposit> deposits,
    required Iterable<CertificateAddress> addresses,
    this.printFeeRial = 300000,
    this.deliveryFeeRial = 1000000,
    this.walletBalanceRial = 2000000,
    this.invoiceData,
    Iterable<CertificateEmbassy> embassies = const [
      CertificateEmbassy(id: 'demo-embassy', label: 'سفارت نمونه'),
    ],
    Iterable<CertificateCurrency> currencies = const [
      CertificateCurrency.usd,
      CertificateCurrency.eur,
      CertificateCurrency.irr,
    ],
  }) : deposits = List.unmodifiable(deposits),
       addresses = List.unmodifiable(addresses),
       embassies = List.unmodifiable(embassies),
       currencies = List.unmodifiable(currencies);
  final List<CertificateEmbassy> embassies;
  final List<CertificateCurrency> currencies;
  final List<ListedDeposit> deposits;
  final List<CertificateAddress> addresses;
  final int printFeeRial, deliveryFeeRial, walletBalanceRial;
  final InvoiceInitialData? invoiceData;
  @override
  List<Object?> get props => [
    deposits,
    addresses,
    printFeeRial,
    deliveryFeeRial,
    walletBalanceRial,
    embassies,
    currencies,
    invoiceData,
  ];
}

class AverageBalanceRequest extends Equatable {
  const AverageBalanceRequest({
    required this.depositId,
    required this.depositNumber,
    required this.applicant,
    required this.province,
    required this.city,
    this.englishIdentity,
    required this.language,
    required this.turnover,
    required this.address,
    required this.fromDate,
    required this.toDate,
    this.recipientName,
    this.recipientNationalId,
    this.agentIdentifier,
    required this.idempotencyKey,
  });
  final String depositId, idempotencyKey;
  final String depositNumber;
  final String? province, city;
  final InvoiceApplicant? applicant;
  final InvoiceEnglishIdentity? englishIdentity;
  final CertificateLanguage language;
  final StatementTurnover turnover;
  final CertificateAddress address;
  final DateTime fromDate, toDate;
  final String? recipientName, recipientNationalId, agentIdentifier;
  @override
  List<Object?> get props => [
    depositId,
    depositNumber,
    applicant,
    englishIdentity,
    province,
    city,
    language,
    turnover,
    address,
    fromDate,
    toDate,
    recipientName,
    recipientNationalId,
    agentIdentifier,
    idempotencyKey,
  ];
  @override
  String toString() => 'AverageBalanceRequest(redacted)';
}

class CertificateReceipt extends Equatable {
  const CertificateReceipt({required this.reference, this.isMock = false});
  final String reference;
  final bool isMock;
  @override
  List<Object?> get props => [reference, isMock];
}
