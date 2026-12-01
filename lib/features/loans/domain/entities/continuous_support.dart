import 'package:equatable/equatable.dart';

import 'deposit_credit.dart';
import 'supporter.dart';

enum ContinuousRecipientKind { ordinary, organization }

enum ContinuousOccurrenceStatus { pending, transferred, cancelled }

class ContinuousRecipient extends Equatable {
  const ContinuousRecipient({
    required this.id,
    required this.kind,
    required this.number,
    required this.name,
    this.nationalId,
  });
  final String id;
  final ContinuousRecipientKind kind;
  final String number;
  final String name;
  final String? nationalId;
  @override
  bool get stringify => false;
  @override
  List<Object?> get props => [id, kind, number, name, nationalId];
}

class ContinuousCatalog extends Equatable {
  ContinuousCatalog({
    required List<CreditDeposit> deposits,
    required List<ContinuousRecipient> organizations,
    required this.bankTime,
    required this.consentVersion,
    this.minimumRial = 1000000,
    this.maximumRial = 100000000000,
    this.maximumMonths = 60,
    this.maximumIntervalDays = 365,
    this.maximumCount = 120,
    this.terms,
  }) : deposits = List.unmodifiable(deposits),
       organizations = List.unmodifiable(organizations);
  final List<CreditDeposit> deposits;
  final List<ContinuousRecipient> organizations;
  final DateTime bankTime;
  final String consentVersion;
  final int minimumRial,
      maximumRial,
      maximumMonths,
      maximumIntervalDays,
      maximumCount;
  final String? terms;
  @override
  List<Object?> get props => [
    deposits,
    organizations,
    bankTime,
    consentVersion,
    minimumRial,
    maximumRial,
    maximumMonths,
    maximumIntervalDays,
    maximumCount,
    terms,
  ];
}

class ContinuousIdentityInput extends Equatable {
  const ContinuousIdentityInput({
    required this.source,
    required this.depositNumber,
    required this.nationalId,
  });
  final CreditDeposit source;
  final String depositNumber, nationalId;
  @override
  bool get stringify => false;
  @override
  List<Object?> get props => [source, depositNumber, nationalId];
}

class ContinuousInquiry extends Equatable {
  const ContinuousInquiry({
    required this.input,
    required this.recipient,
    required this.token,
    required this.expiresAt,
  });
  final ContinuousIdentityInput input;
  final ContinuousRecipient recipient;
  final String token;
  final DateTime expiresAt;
  @override
  bool get stringify => false;
  @override
  List<Object?> get props => [input, recipient, token, expiresAt];
}

class ContinuousTransfer extends Equatable {
  const ContinuousTransfer({required this.mode, this.amountRial, this.months});
  final SupporterTransferMode mode;
  final int? amountRial, months;
  @override
  List<Object?> get props => [mode, amountRial, months];
}

class ContinuousSchedule extends Equatable {
  const ContinuousSchedule({
    required this.intervalDays,
    required this.count,
    required this.startsAt,
    required this.endsAt,
  });
  final int intervalDays, count;
  final DateTime startsAt, endsAt;
  @override
  List<Object?> get props => [intervalDays, count, startsAt, endsAt];
}

class ContinuousSupportRequest extends Equatable {
  const ContinuousSupportRequest({
    required this.source,
    required this.recipient,
    required this.transfer,
    required this.schedule,
    required this.smsEnabled,
    required this.description,
    required this.consentVersion,
    required this.idempotencyKey,
    this.inquiry,
  });
  final CreditDeposit source;
  final ContinuousRecipient recipient;
  final ContinuousTransfer transfer;
  final ContinuousSchedule schedule;
  final bool smsEnabled;
  final String description, consentVersion, idempotencyKey;
  final ContinuousInquiry? inquiry;
  @override
  bool get stringify => false;
  @override
  List<Object?> get props => [
    source,
    recipient,
    transfer,
    schedule,
    smsEnabled,
    description,
    consentVersion,
    idempotencyKey,
    inquiry,
  ];
}

class ContinuousOccurrence extends Equatable {
  const ContinuousOccurrence({
    required this.id,
    required this.scheduledAt,
    required this.status,
    required this.canCancel,
    this.transferredAt,
    this.cancelledAt,
  });
  final String id;
  final DateTime scheduledAt;
  final ContinuousOccurrenceStatus status;
  final bool canCancel;
  final DateTime? transferredAt, cancelledAt;
  @override
  List<Object?> get props => [
    id,
    scheduledAt,
    status,
    canCancel,
    transferredAt,
    cancelledAt,
  ];
}

class ContinuousPlan extends Equatable {
  ContinuousPlan({
    required this.id,
    required this.request,
    required this.createdAt,
    required List<ContinuousOccurrence> occurrences,
    required this.canCancel,
    required this.revision,
  }) : occurrences = List.unmodifiable(occurrences);
  final String id;
  final ContinuousSupportRequest request;
  final DateTime createdAt;
  final List<ContinuousOccurrence> occurrences;
  final bool canCancel;
  final int revision;
  @override
  bool get stringify => false;
  @override
  List<Object?> get props => [
    id,
    request,
    createdAt,
    occurrences,
    canCancel,
    revision,
  ];
}

class ContinuousReceipt extends Equatable {
  const ContinuousReceipt({required this.trackingId, required this.plan});
  final String trackingId;
  final ContinuousPlan plan;
  @override
  List<Object?> get props => [trackingId, plan];
}

class ContinuousReportCatalog extends Equatable {
  ContinuousReportCatalog({
    required List<ContinuousPlan> plans,
    required this.bankTime,
    required this.eligibleSince,
  }) : plans = List.unmodifiable(plans);
  final List<ContinuousPlan> plans;
  final DateTime bankTime, eligibleSince;
  @override
  List<Object?> get props => [plans, bankTime, eligibleSince];
}

class ContinuousOccurrenceCancellation extends Equatable {
  const ContinuousOccurrenceCancellation({
    required this.plan,
    required this.occurrence,
    required this.idempotencyKey,
  });
  final ContinuousPlan plan;
  final ContinuousOccurrence occurrence;
  final String idempotencyKey;
  @override
  bool get stringify => false;
  @override
  List<Object?> get props => [plan, occurrence, idempotencyKey];
}

class ContinuousPlanCancellation extends Equatable {
  const ContinuousPlanCancellation({
    required this.plan,
    required this.idempotencyKey,
  });
  final ContinuousPlan plan;
  final String idempotencyKey;
  @override
  bool get stringify => false;
  @override
  List<Object?> get props => [plan, idempotencyKey];
}
