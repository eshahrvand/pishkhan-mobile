import 'package:pishkhan_mobile/core/result/result.dart';

import '../entities/deposit_credit.dart';

abstract interface class DepositCreditRepository {
  Future<Result<DepositCreditCatalog>> fetchCatalog();
  Future<Result<DepositCreditReceipt>> submit(DepositCreditRequest request);
}
