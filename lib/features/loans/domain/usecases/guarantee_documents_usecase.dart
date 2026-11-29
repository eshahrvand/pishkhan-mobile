import 'package:pishkhan_mobile/core/result/failure.dart';
import 'package:pishkhan_mobile/core/result/result.dart';

import '../entities/guarantee_document.dart';
import '../repositories/guarantee_documents_repository.dart';

class FetchGuaranteeDocumentsUseCase {
  const FetchGuaranteeDocumentsUseCase(this.repository);
  final GuaranteeDocumentsRepository repository;
  Future<Result<GuaranteeDocumentCatalog>> call() async {
    try {
      return await repository.fetchCatalog();
    } catch (_) {
      return const Err(UnexpectedFailure());
    }
  }
}

class InquireGuaranteeDocumentUseCase {
  const InquireGuaranteeDocumentUseCase(this.repository);
  final GuaranteeDocumentsRepository repository;
  Future<Result<GuaranteeDocumentInquiry>> call(
    GuaranteeDocumentType type,
    String identifier,
  ) async {
    try {
      return await repository.inquire(type, identifier);
    } catch (_) {
      return const Err(UnexpectedFailure());
    }
  }
}

class SubmitGuaranteeReturnUseCase {
  const SubmitGuaranteeReturnUseCase(this.repository);
  final GuaranteeDocumentsRepository repository;
  Future<Result<GuaranteeReturnReceipt>> call(
    GuaranteeReturnRequest request,
  ) async {
    try {
      return await repository.submit(request);
    } catch (_) {
      return const Err(UnexpectedFailure());
    }
  }
}
