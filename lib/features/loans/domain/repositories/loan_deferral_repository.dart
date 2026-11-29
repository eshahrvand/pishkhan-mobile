import 'package:pishkhan_mobile/core/result/result.dart';

import '../entities/loan_deferral.dart';

abstract interface class LoanDeferralRepository {
  Future<Result<LoanDeferralCatalog>> fetchCatalog();
  Future<Result<LoanDeferralReceipt>> submit(LoanDeferralRequest request);
}
