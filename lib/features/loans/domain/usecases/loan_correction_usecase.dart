import 'package:pishkhan_mobile/core/result/failure.dart';
import 'package:pishkhan_mobile/core/result/result.dart';

import '../entities/loan_correction.dart';
import '../repositories/loan_correction_repository.dart';

class FetchLoanCorrectionCatalogUseCase {
  const FetchLoanCorrectionCatalogUseCase(this.repository);
  final LoanCorrectionRepository repository;
  Future<Result<LoanCorrectionCatalog>> call() async {
    try {
      return await repository.fetchCatalog();
    } catch (_) {
      return const Err(UnexpectedFailure());
    }
  }
}

class SubmitLoanCorrectionUseCase {
  const SubmitLoanCorrectionUseCase(this.repository);
  final LoanCorrectionRepository repository;
  Future<Result<LoanCorrectionOutcome>> call(
    LoanCorrectionRequest request,
  ) async {
    try {
      return await repository.submit(request);
    } catch (_) {
      return const Err(UnexpectedFailure());
    }
  }
}
