import 'package:pishkhan_mobile/core/result/result.dart';

import '../entities/continuous_support.dart';

abstract interface class ContinuousSupportRepository {
  Future<Result<ContinuousCatalog>> fetchCatalog();
  Future<Result<ContinuousInquiry>> inquire(ContinuousIdentityInput input);
  Future<Result<ContinuousReceipt>> submit(ContinuousSupportRequest request);
  Future<Result<ContinuousReportCatalog>> fetchReports();
  Future<Result<ContinuousPlan>> cancelOccurrence(
    ContinuousOccurrenceCancellation request,
  );
  Future<Result<ContinuousPlan>> cancelPlan(ContinuousPlanCancellation request);
}
