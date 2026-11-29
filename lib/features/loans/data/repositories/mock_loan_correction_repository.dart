import 'package:pishkhan_mobile/core/requests/submitted_request_store.dart';
import 'package:pishkhan_mobile/core/result/failure.dart';
import 'package:pishkhan_mobile/core/result/result.dart';

import '../../domain/entities/loan_correction.dart';
import '../../domain/repositories/loan_correction_repository.dart';
import '../../domain/repositories/loan_application_repository.dart';
import 'mock_loan_details.dart';

/// Demo review requests only. Never refunds money or changes installments.
class MockLoanCorrectionRepository implements LoanCorrectionRepository {
  MockLoanCorrectionRepository(
    this.requests,
    this.applications, {
    this.paymentCount = 2,
    this.delay = const Duration(milliseconds: 250),
  });
  final SubmittedRequestStore requests;
  final LoanApplicationRepository applications;
  final int paymentCount;
  final Duration delay;
  final Map<String, (LoanCorrectionRequest, LoanCorrectionReceipt)> _receipts =
      {};
  int _serial = 223456788;

  List<CorrectablePayment> _payments() => [
    for (final loan in mockLoanDetails(paymentCount))
      CorrectablePayment(
        id: 'advance-${loan.id}',
        loan: loan,
        depositNumber: '10.12345678.2',
        amountRial: 50000000,
        paidAt: DateTime.utc(2026, 10, 23),
        isFullyPaid: true,
        isAdvancePayment: true,
      ),
  ];

  bool _isPending(String id) => requests.records.any(
    (request) =>
        request.serviceId == 'loan-correct-installments' &&
        !request.isCancelled &&
        request.itemIds.contains(id),
  );

  @override
  Future<Result<LoanCorrectionCatalog>> fetchCatalog() async {
    await Future<void>.delayed(delay);
    return Success(
      LoanCorrectionCatalog(
        payments: _payments()
            .where(
              (payment) =>
                  payment.isFullyPaid &&
                  payment.isAdvancePayment &&
                  !_isPending(payment.id),
            )
            .toList(),
        consentVersion: 'demo-correction-v1',
      ),
    );
  }

  @override
  Future<Result<LoanCorrectionOutcome>> submit(
    LoanCorrectionRequest request,
  ) async {
    await Future<void>.delayed(delay);
    final previous = _receipts[request.idempotencyKey];
    if (previous != null) {
      return previous.$1 == request
          ? Success(previous.$2)
          : const Err(DataFailure('loan.correction.identity_changed'));
    }
    final available = _payments();
    if (request.payments.isEmpty ||
        request.consentVersion != 'demo-correction-v1' ||
        request.payments.map((payment) => payment.id).toSet().length !=
            request.payments.length ||
        request.payments.any(
          (payment) =>
              !payment.isFullyPaid ||
              !payment.isAdvancePayment ||
              !available.contains(payment),
        )) {
      return const Err(DataFailure('loan.correction.unavailable'));
    }
    // The demo bank rechecks its actual loan application adapter before commit.
    final active = await applications.fetchCatalog();
    switch (active) {
      case Err(:final failure):
        return Err(failure);
      case Success(:final data):
        final activeNumber = data.currentDraft?.id ?? data.latestRecord?.id;
        if (activeNumber != null) {
          return Success(LoanCorrectionBlocked(activeNumber));
        }
    }
    // Recheck after the await: simultaneous requests must not consume a document twice.
    final committed = _receipts[request.idempotencyKey];
    if (committed != null) {
      return committed.$1 == request
          ? Success(committed.$2)
          : const Err(DataFailure('loan.correction.identity_changed'));
    }
    if (request.payments.any((payment) => _isPending(payment.id))) {
      return const Err(DataFailure('loan.correction.already_requested'));
    }
    final receipt = LoanCorrectionReceipt(
      trackingId: '${++_serial}',
      createdAt: DateTime.now().toUtc(),
    );
    _receipts[request.idempotencyKey] = (request, receipt);
    requests.record(
      SubmittedRequest(
        trackingId: receipt.trackingId,
        serviceId: 'loan-correct-installments',
        referenceNumber: request.payments
            .map((payment) => payment.loan.number)
            .toSet()
            .join(', '),
        itemIds: request.payments.map((payment) => payment.id).toList(),
        createdAt: receipt.createdAt,
      ),
    );
    return Success(receipt);
  }
}
