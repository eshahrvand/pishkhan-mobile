import 'package:pishkhan_mobile/core/result/result.dart';
import 'package:pishkhan_mobile/core/result/failure.dart';

import '../entities/support_report.dart';
import '../repositories/support_reports_repository.dart';

class FetchSupportReportsUseCase {
  const FetchSupportReportsUseCase(this.repository);
  final SupportReportsRepository repository;
  Future<Result<SupportReportCatalog>> call() async {
    try {
      return await repository.fetchReports();
    } catch (_) {
      return const Err(UnexpectedFailure());
    }
  }
}

class ReturnSupportCreditUseCase {
  const ReturnSupportCreditUseCase(this.repository);
  final SupportReportsRepository repository;
  Future<Result<SupportReport>> call(SupportReturnRequest request) async {
    try {
      final result = await repository.returnSupport(request);
      return switch (result) {
        Err(:final failure) => Err(failure),
        Success(:final data) =>
          data.id == request.report.id &&
                  data.direction == SupportReportDirection.received &&
                  data.status == SupportReportStatus.returned &&
                  data.amountRial == request.report.amountRial &&
                  data.myDeposit == request.report.myDeposit &&
                  data.otherDeposit == request.report.otherDeposit &&
                  data.months == request.report.months &&
                  !data.canReturn
              ? Success(data)
              : const Err(
                  DataFailure('support-report.return.identity_changed'),
                ),
      };
    } catch (_) {
      return const Err(UnexpectedFailure());
    }
  }
}
