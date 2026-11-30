import 'package:pishkhan_mobile/core/result/result.dart';

import '../entities/support_report.dart';

abstract interface class SupportReportsRepository {
  Future<Result<SupportReportCatalog>> fetchReports();
  Future<Result<SupportReport>> returnSupport(SupportReturnRequest request);
}
