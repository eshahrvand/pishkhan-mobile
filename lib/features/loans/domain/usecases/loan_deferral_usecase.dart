import 'package:pishkhan_mobile/core/result/result.dart';
import 'package:pishkhan_mobile/core/result/failure.dart';

import '../entities/loan_deferral.dart';
import '../repositories/loan_deferral_repository.dart';

class FetchLoanDeferralCatalogUseCase {
  const FetchLoanDeferralCatalogUseCase(this.repository);
  final LoanDeferralRepository repository;
  Future<Result<LoanDeferralCatalog>> call() async {
    try {
      return await repository.fetchCatalog();
    } catch (_) {
      return const Err(UnexpectedFailure());
    }
  }
}

class SubmitLoanDeferralUseCase {
  const SubmitLoanDeferralUseCase(this.repository);
  final LoanDeferralRepository repository;
  Future<Result<LoanDeferralReceipt>> call(LoanDeferralRequest request) async {
    try {
      return await repository.submit(request);
    } catch (_) {
      return const Err(UnexpectedFailure());
    }
  }
}
