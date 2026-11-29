import 'package:pishkhan_mobile/features/loans/domain/entities/loan_details.dart';

import 'mock_loan_details.dart';

import 'package:pishkhan_mobile/core/requests/submitted_request_store.dart';
import 'package:pishkhan_mobile/core/result/result.dart';
import 'package:pishkhan_mobile/core/result/failure.dart';

import '../../domain/entities/loan_deferral.dart';
import '../../domain/repositories/loan_deferral_repository.dart';

/// In-memory review requests only: does not alter a real loan or repayment plan.
class MockLoanDeferralRepository implements LoanDeferralRepository {
  MockLoanDeferralRepository(
    this.requests, {
    this.loanCount = 2,
    this.delay = const Duration(milliseconds: 250),
  });
  final SubmittedRequestStore requests;
  final int loanCount;
  final Duration delay;
  final Map<String, (LoanDeferralRequest, LoanDeferralReceipt)> _receipts = {};
  int _serial = 123456788;

  List<LoanDetails> _loans() => mockLoanDetails(loanCount);

  bool _isPending(String loanNumber) => requests.records.any(
    (request) =>
        request.serviceId == 'loan-defer' &&
        request.referenceNumber == loanNumber &&
        !request.isCancelled,
  );

  @override
  Future<Result<LoanDeferralCatalog>> fetchCatalog() async {
    await Future<void>.delayed(delay);
    return Success(
      LoanDeferralCatalog(
        loans: _loans().where((loan) => !_isPending(loan.number)).toList(),
        borrowerName: 'علی جعفری',
        nationalId: '0081234567',
        consentVersion: 'demo-deferral-v1',
      ),
    );
  }

  @override
  Future<Result<LoanDeferralReceipt>> submit(
    LoanDeferralRequest request,
  ) async {
    await Future<void>.delayed(delay);
    final previous = _receipts[request.idempotencyKey];
    if (previous != null) {
      return previous.$1 == request
          ? Success(previous.$2)
          : const Err(DataFailure('loan.deferral.identity_changed'));
    }
    if (!_loans().contains(request.loan) ||
        request.consentVersion != 'demo-deferral-v1' ||
        request.maximumInstallments != 60) {
      return const Err(DataFailure('loan.deferral.unavailable'));
    }
    if (_isPending(request.loan.number)) {
      return const Err(DataFailure('loan.deferral.already_requested'));
    }
    final receipt = LoanDeferralReceipt(
      trackingId: '${++_serial}',
      loanNumber: request.loan.number,
      createdAt: DateTime.now().toUtc(),
    );
    _receipts[request.idempotencyKey] = (request, receipt);
    requests.record(
      SubmittedRequest(
        trackingId: receipt.trackingId,
        serviceId: 'loan-defer',
        referenceNumber: receipt.loanNumber,
        createdAt: receipt.createdAt,
      ),
    );
    return Success(receipt);
  }
}
