import 'package:pishkhan_mobile/core/result/result.dart';

import '../entities/guarantee_document.dart';

abstract interface class GuaranteeDocumentsRepository {
  Future<Result<GuaranteeDocumentCatalog>> fetchCatalog();
  Future<Result<GuaranteeDocumentInquiry>> inquire(
    GuaranteeDocumentType type,
    String identifier,
  );
  Future<Result<GuaranteeReturnReceipt>> submit(GuaranteeReturnRequest request);
}
