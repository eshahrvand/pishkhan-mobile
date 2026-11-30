import 'package:pishkhan_mobile/core/requests/submitted_request_store.dart';
import 'package:pishkhan_mobile/core/result/failure.dart';
import 'package:pishkhan_mobile/core/result/result.dart';

import '../../domain/entities/deposit_credit.dart';
import '../../domain/repositories/deposit_credit_repository.dart';

/// Demo request journal only; no bank balance or credit is transferred.
class MockDepositCreditRepository implements DepositCreditRepository {
  MockDepositCreditRepository(
    this.requests, {
    this.delay = const Duration(milliseconds: 250),
  });
  final SubmittedRequestStore requests;
  final Duration delay;
  final Map<String, (DepositCreditRequest, DepositCreditReceipt)> _receipts =
      {};
  int _serial = 133456788;
  static const deposits = [
    CreditDeposit(
      id: 'credit-1',
      number: '10.234567.1',
      type: CreditDepositType.current,
      creditRial: 2000000000,
    ),
    CreditDeposit(
      id: 'credit-2',
      number: '10.234567.2',
      type: CreditDepositType.interestFree,
      creditRial: 2000000000,
    ),
    CreditDeposit(
      id: 'credit-3',
      number: '10.234567.3',
      type: CreditDepositType.interestFree,
      creditRial: 3000000000,
    ),
  ];
  @override
  Future<Result<DepositCreditCatalog>> fetchCatalog() async {
    await Future<void>.delayed(delay);
    return Success(
      DepositCreditCatalog(
        deposits: deposits,
        consentVersion: 'demo-credit-v1',
      ),
    );
  }

  @override
  Future<Result<DepositCreditReceipt>> submit(
    DepositCreditRequest request,
  ) async {
    await Future<void>.delayed(delay);
    final previous = _receipts[request.idempotencyKey];
    if (previous != null) {
      return previous.$1 == request
          ? Success(previous.$2)
          : const Err(DataFailure('loan.credit.identity_changed'));
    }
    if (!deposits.contains(request.destination) ||
        request.consentVersion != 'demo-credit-v1' ||
        request.allocations.isEmpty ||
        request.allocations
                .map((allocation) => allocation.deposit.id)
                .toSet()
                .length !=
            request.allocations.length ||
        request.allocations.any(
          (allocation) =>
              !deposits.contains(allocation.deposit) ||
              allocation.deposit == request.destination ||
              allocation.amountRial < 1000000 ||
              allocation.amountRial > allocation.deposit.creditRial ||
              allocation.amountRial % 1000000 != 0,
        )) {
      return const Err(DataFailure('loan.credit.invalid_request'));
    }
    final sourceIds = request.allocations
        .map((allocation) => allocation.deposit.id)
        .toSet();
    if (requests.records.any(
      (record) =>
          record.serviceId == 'loan-consolidate' &&
          !record.isCancelled &&
          record.itemIds.any(sourceIds.contains),
    )) {
      return const Err(DataFailure('loan.credit.already_requested'));
    }
    final receipt = DepositCreditReceipt(
      trackingId: '${++_serial}',
      createdAt: DateTime.now().toUtc(),
    );
    _receipts[request.idempotencyKey] = (request, receipt);
    requests.record(
      SubmittedRequest(
        trackingId: receipt.trackingId,
        serviceId: 'loan-consolidate',
        referenceNumber: request.destination.number,
        createdAt: receipt.createdAt,
        itemIds: sourceIds.toList(),
      ),
    );
    return Success(receipt);
  }
}
