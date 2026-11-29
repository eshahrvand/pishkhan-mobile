import 'package:pishkhan_mobile/core/result/result.dart';

import '../entities/loan_correction.dart';

abstract interface class LoanCorrectionRepository {
  Future<Result<LoanCorrectionCatalog>> fetchCatalog();
  Future<Result<LoanCorrectionOutcome>> submit(LoanCorrectionRequest request);
}
