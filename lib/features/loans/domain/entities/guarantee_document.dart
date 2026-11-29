import 'package:equatable/equatable.dart';
import 'package:pishkhan_mobile/core/validators/code_validator.dart';

import 'loan_application.dart';

enum GuaranteeDocumentType { electronicCheque, digitalNote }

enum GuaranteeDocumentStatus {
  underReview,
  returnable,
  returned,
  rejected,
  inUse,
}

enum GuaranteeDocumentTab { ready, active, history }

enum GuaranteeReturnSource { list, manual }

class GuaranteeDocument extends Equatable {
  const GuaranteeDocument({
    required this.type,
    required this.identifier,
    required this.status,
    this.loanNumber,
  });
  final GuaranteeDocumentType type;
  final String identifier;
  final GuaranteeDocumentStatus status;
  final String? loanNumber;
  String get id => '${type.name}:$identifier';
  GuaranteeDocument withStatus(GuaranteeDocumentStatus status) =>
      GuaranteeDocument(
        type: type,
        identifier: identifier,
        status: status,
        loanNumber: loanNumber,
      );
  @override
  List<Object?> get props => [type, identifier, status, loanNumber];
}

class GuaranteeDocumentCatalog extends Equatable {
  GuaranteeDocumentCatalog({
    required List<GuaranteeDocument> ready,
    required List<GuaranteeDocument> active,
    required List<GuaranteeDocument> history,
    required this.consentVersion,
    this.terms,
  }) : ready = List.unmodifiable(ready),
       active = List.unmodifiable(active),
       history = List.unmodifiable(history);
  final List<GuaranteeDocument> ready;
  final List<GuaranteeDocument> active;
  final List<GuaranteeDocument> history;
  final String consentVersion;
  final String? terms;
  @override
  List<Object?> get props => [ready, active, history, consentVersion, terms];
}

class GuaranteeDocumentInquiry extends Equatable {
  const GuaranteeDocumentInquiry({
    required this.document,
    required this.token,
    required this.expiresAt,
  });
  final GuaranteeDocument document;
  final String token;
  final DateTime expiresAt;
  @override
  List<Object?> get props => [document, token, expiresAt];
}

class GuaranteeReturnRequest extends Equatable {
  GuaranteeReturnRequest({
    required List<GuaranteeDocument> documents,
    required this.consentVersion,
    required this.source,
    required this.idempotencyKey,
    this.inquiryToken,
  }) : documents = List.unmodifiable(documents);
  final List<GuaranteeDocument> documents;
  final String consentVersion;
  final GuaranteeReturnSource source;
  final String idempotencyKey;
  final String? inquiryToken;
  @override
  List<Object?> get props => [
    documents,
    consentVersion,
    source,
    idempotencyKey,
    inquiryToken,
  ];
}

class GuaranteeReturnReceipt extends Equatable {
  const GuaranteeReturnReceipt({
    required this.trackingId,
    required this.createdAt,
  });
  final String trackingId;
  final DateTime createdAt;
  @override
  List<Object?> get props => [trackingId, createdAt];
}

abstract final class GuaranteeIdentifierValidator {
  static bool isValid(GuaranteeDocumentType type, String identifier) =>
      switch (type) {
        GuaranteeDocumentType.electronicCheque => CodeValidator.isValid(
          identifier,
          length: 16,
        ),
        GuaranteeDocumentType.digitalNote => LoanInstrumentValidator.isValid(
          identifier,
        ),
      };
}
