import 'package:pishkhan_mobile/core/result/failure.dart';
import 'package:pishkhan_mobile/core/result/result.dart';
import 'package:pishkhan_mobile/core/requests/submitted_request_store.dart';

import '../../domain/entities/request_report.dart';
import '../../domain/repositories/request_reports_repository.dart';

/// In-memory demonstration data; never cancels a real banking request.
class MockRequestReportsRepository implements RequestReportsRepository {
  MockRequestReportsRepository({this.now, this.submittedRequests});

  final DateTime Function()? now;
  final SubmittedRequestStore? submittedRequests;
  List<RequestReport>? _reports;
  final Map<String, RequestReport> _cancellations = {};

  @override
  Future<Result<RequestReportCatalog>> fetchReports() async {
    try {
      await Future<void>.delayed(const Duration(milliseconds: 250));
      final time = (now?.call() ?? DateTime.now()).toUtc();
      _reports ??= _seedReports(time);
      final journalIds = (submittedRequests?.records ?? <SubmittedRequest>[])
          .map((request) => request.trackingId)
          .toSet();
      _reports = [
        for (final request
            in submittedRequests?.records ?? <SubmittedRequest>[])
          if ((request.serviceId == 'loan-defer' ||
              request.serviceId == 'loan-correct-installments' ||
              request.serviceId == 'loan-guarantee-documents' ||
              request.serviceId == 'loan-consolidate' ||
              request.serviceId == 'loan-introduce' ||
              request.serviceId == 'loan-deposit' ||
              request.serviceId == 'loan-continuous-support'))
            RequestReport(
              trackingId: request.trackingId,
              type: switch (request.serviceId) {
                'loan-defer' => ReportRequestType.loanDeferral,
                'loan-correct-installments' => ReportRequestType.loanCorrection,
                'loan-consolidate' => ReportRequestType.depositCredit,
                'loan-introduce' => ReportRequestType.supporter,
                'loan-deposit' => ReportRequestType.installmentDeposit,
                'loan-continuous-support' =>
                  ReportRequestType.continuousSupport,
                _ => ReportRequestType.guaranteeReturn,
              },
              createdAt: request.createdAt,
              status: request.isCancelled
                  ? ReportRequestStatus.cancelled
                  : request.effectiveAt != null &&
                        !time.isBefore(request.effectiveAt!)
                  ? ReportRequestStatus.completed
                  : ReportRequestStatus.awaitingApproval,
              details: request.referenceNumber,
            ),
        ..._reports!.where((report) => !journalIds.contains(report.trackingId)),
      ];
      return Success(RequestReportCatalog(reports: _reports!, bankTime: time));
    } catch (_) {
      return const Err(UnexpectedFailure());
    }
  }

  @override
  Future<Result<RequestReport>> cancelRequest({
    required String trackingId,
    required String idempotencyKey,
  }) async {
    try {
      await Future<void>.delayed(const Duration(milliseconds: 350));
      final previous = _cancellations[idempotencyKey];
      if (previous != null) {
        return previous.trackingId == trackingId
            ? Success(previous)
            : const Err(DataFailure('request.identity.changed'));
      }
      final report = _reports
          ?.where((report) => report.trackingId == trackingId)
          .firstOrNull;
      if (report == null ||
          report.status != ReportRequestStatus.awaitingApproval) {
        return const Err(DataFailure('request.cancellation.unavailable'));
      }
      final record = submittedRequests?.records
          .where((item) => item.trackingId == trackingId)
          .firstOrNull;
      if (record?.effectiveAt != null &&
          !(now?.call() ?? DateTime.now()).toUtc().isBefore(
            record!.effectiveAt!,
          )) {
        return const Err(DataFailure('request.cancellation.unavailable'));
      }
      final cancelled = report.withStatus(ReportRequestStatus.cancelled);
      _reports = [
        for (final item in _reports!)
          if (item.trackingId == trackingId) cancelled else item,
      ];
      _cancellations[idempotencyKey] = cancelled;
      submittedRequests?.cancel(trackingId);
      return Success(cancelled);
    } catch (_) {
      return const Err(UnexpectedFailure());
    }
  }

  List<RequestReport> _seedReports(DateTime time) {
    return [
      for (var index = 0; index < 9; index++)
        RequestReport(
          trackingId: '137/${487567 + index}',
          type: index < 4
              ? ReportRequestType.installmentDeposit
              : ReportRequestType.values[index - 4],
          createdAt: time.subtract(
            Duration(days: [0, 2, 8, 20, 35, 60, 85, 95, 120][index]),
          ),
          status: ReportRequestStatus
              .values[index % ReportRequestStatus.values.length],
          details: index < 4
              ? 'درخواست تغییر سپرده جهت کسر اقساط'
              : 'درخواست ثبت‌شده آزمایشی',
          showListDetails: index != 0,
        ),
    ];
  }
}
