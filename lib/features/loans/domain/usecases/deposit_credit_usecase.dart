import 'package:pishkhan_mobile/core/result/failure.dart';
import 'package:pishkhan_mobile/core/result/result.dart';

import '../entities/deposit_credit.dart';
import '../repositories/deposit_credit_repository.dart';

class FetchDepositCreditCatalogUseCase {
  const FetchDepositCreditCatalogUseCase(this.repository);
  final DepositCreditRepository repository;
  Future<Result<DepositCreditCatalog>> call() async {
    try {
      return await repository.fetchCatalog();
    } catch (_) {
      return const Err(UnexpectedFailure());
    }
  }
}

class SubmitDepositCreditUseCase {
  const SubmitDepositCreditUseCase(this.repository);
  final DepositCreditRepository repository;
  Future<Result<DepositCreditReceipt>> call(
    DepositCreditRequest request,
  ) async {
    try {
      return await repository.submit(request);
    } catch (_) {
      return const Err(UnexpectedFailure());
    }
  }
}
