import 'package:pishkhan_mobile/core/requests/submitted_request_store.dart';
import 'package:pishkhan_mobile/core/result/failure.dart';
import 'package:pishkhan_mobile/core/result/result.dart';

import '../../domain/entities/guarantee_document.dart';
import '../../domain/repositories/guarantee_documents_repository.dart';

/// In-memory review requests only; never releases or returns a real security.
class MockGuaranteeDocumentsRepository implements GuaranteeDocumentsRepository {
  MockGuaranteeDocumentsRepository(
    this.requests, {
    this.readyCount = 2,
    this.delay = const Duration(milliseconds: 250),
    this.now,
  });
  final SubmittedRequestStore requests;
  final int readyCount;
  final Duration delay;
  final DateTime Function()? now;
  final Map<String, GuaranteeDocumentInquiry> _inquiries = {};
  final Map<String, (GuaranteeReturnRequest, GuaranteeReturnReceipt)>
  _receipts = {};
  int _serial = 323456788;
  DateTime _time() => (now?.call() ?? DateTime.now()).toUtc();

  List<GuaranteeDocument> _ready() => [
    for (var i = 0; i < readyCount; i++)
      GuaranteeDocument(
        type: i.isEven
            ? GuaranteeDocumentType.electronicCheque
            : GuaranteeDocumentType.digitalNote,
        identifier: '${1234567890123456 + i}',
        status: GuaranteeDocumentStatus.returnable,
      ),
  ];
  List<GuaranteeDocument> _active() => const [
    GuaranteeDocument(
      type: GuaranteeDocumentType.electronicCheque,
      identifier: '2234567890123456',
      status: GuaranteeDocumentStatus.inUse,
      loanNumber: '10-122-12345678-8',
    ),
    GuaranteeDocument(
      type: GuaranteeDocumentType.digitalNote,
      identifier: '2234567890123457',
      status: GuaranteeDocumentStatus.inUse,
      loanNumber: '10-122-12345678-8',
    ),
  ];
  List<GuaranteeDocument> _history() => [
    const GuaranteeDocument(
      type: GuaranteeDocumentType.electronicCheque,
      identifier: '3234567890123456',
      status: GuaranteeDocumentStatus.underReview,
    ),
    if (_ready().isNotEmpty) _ready().first,
    const GuaranteeDocument(
      type: GuaranteeDocumentType.electronicCheque,
      identifier: '4234567890123456',
      status: GuaranteeDocumentStatus.returned,
    ),
    const GuaranteeDocument(
      type: GuaranteeDocumentType.electronicCheque,
      identifier: '5234567890123456',
      status: GuaranteeDocumentStatus.rejected,
    ),
    _active().first,
  ];

  bool _isPending(String id) => requests.records.any(
    (request) =>
        request.serviceId == 'loan-guarantee-documents' &&
        !request.isCancelled &&
        request.itemIds.contains(id),
  );

  @override
  Future<Result<GuaranteeDocumentCatalog>> fetchCatalog() async {
    await Future<void>.delayed(delay);
    final submitted = {
      for (final pair in _receipts.values)
        for (final document in pair.$1.documents)
          document.id: document.withStatus(
            _isPending(document.id)
                ? GuaranteeDocumentStatus.underReview
                : GuaranteeDocumentStatus.returnable,
          ),
    };
    return Success(
      GuaranteeDocumentCatalog(
        ready: _ready().where((document) => !_isPending(document.id)).toList(),
        active: _active(),
        history: [
          ...submitted.values,
          ..._history().where(
            (document) => !submitted.containsKey(document.id),
          ),
        ],
        consentVersion: 'demo-guarantee-v1',
      ),
    );
  }

  @override
  Future<Result<GuaranteeDocumentInquiry>> inquire(
    GuaranteeDocumentType type,
    String identifier,
  ) async {
    await Future<void>.delayed(delay);
    if (!GuaranteeIdentifierValidator.isValid(type, identifier) ||
        identifier == '0000000000000000') {
      return const Err(DataFailure('guarantee.document.not_found'));
    }
    final document =
        [..._ready(), ..._active(), ..._history()]
            .where((item) => item.type == type && item.identifier == identifier)
            .firstOrNull ??
        GuaranteeDocument(
          type: type,
          identifier: identifier,
          status: GuaranteeDocumentStatus.returnable,
        );
    final inquiry = GuaranteeDocumentInquiry(
      document: _isPending(document.id)
          ? document.withStatus(GuaranteeDocumentStatus.underReview)
          : document,
      token: 'inquiry-${_inquiries.length + 1}',
      expiresAt: _time().add(const Duration(minutes: 5)),
    );
    _inquiries[inquiry.token] = inquiry;
    return Success(inquiry);
  }

  @override
  Future<Result<GuaranteeReturnReceipt>> submit(
    GuaranteeReturnRequest request,
  ) async {
    await Future<void>.delayed(delay);
    final previous = _receipts[request.idempotencyKey];
    if (previous != null) {
      return previous.$1 == request
          ? Success(previous.$2)
          : const Err(DataFailure('guarantee.request.identity_changed'));
    }
    if (request.consentVersion != 'demo-guarantee-v1' ||
        request.documents.isEmpty ||
        request.documents.map((document) => document.id).toSet().length !=
            request.documents.length ||
        request.documents.any(
          (document) =>
              document.status != GuaranteeDocumentStatus.returnable ||
              _isPending(document.id),
        )) {
      return const Err(DataFailure('guarantee.request.unavailable'));
    }
    if (request.source == GuaranteeReturnSource.manual) {
      final inquiry = _inquiries[request.inquiryToken];
      if (inquiry == null ||
          !inquiry.expiresAt.isAfter(_time()) ||
          request.documents.length != 1 ||
          request.documents.single != inquiry.document) {
        return const Err(DataFailure('guarantee.inquiry.expired'));
      }
    } else if (request.inquiryToken != null ||
        request.documents.any((document) => !_ready().contains(document))) {
      return const Err(DataFailure('guarantee.request.unavailable'));
    }
    final receipt = GuaranteeReturnReceipt(
      trackingId: '${++_serial}',
      createdAt: _time(),
    );
    _receipts[request.idempotencyKey] = (request, receipt);
    requests.record(
      SubmittedRequest(
        trackingId: receipt.trackingId,
        serviceId: 'loan-guarantee-documents',
        referenceNumber: request.documents
            .map((document) => document.identifier)
            .join(', '),
        itemIds: request.documents.map((document) => document.id).toList(),
        createdAt: receipt.createdAt,
      ),
    );
    return Success(receipt);
  }
}
