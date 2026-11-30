import 'package:pishkhan_mobile/core/requests/submitted_request_store.dart';
import 'package:pishkhan_mobile/core/result/failure.dart';
import 'package:pishkhan_mobile/core/result/result.dart';

import '../../domain/entities/deposit_credit.dart';
import '../../domain/entities/supporter.dart';
import '../../domain/repositories/supporter_repository.dart';

/// A request-only demo. No bank credit or balance is transferred.
class MockSupporterRepository implements SupporterRepository {
  MockSupporterRepository(
    this.requests, {
    this.delay = const Duration(milliseconds: 250),
  });
  final SubmittedRequestStore requests;
  final Duration delay;
  int _serial = 423456788;
  final Map<String, (SupporterRequest, SupporterReceipt)> _receipts = {};
  static const deposits = [
    CreditDeposit(
      id: 'supporter-source-1',
      number: '10.10009753.8',
      type: CreditDepositType.interestFree,
      creditRial: 5000000000,
    ),
    CreditDeposit(
      id: 'supporter-source-2',
      number: '10.10009753.9',
      type: CreditDepositType.current,
      creditRial: 3000000000,
    ),
  ];
  static const identities = [
    SupporterIdentity(
      depositNumber: '10.234567.1',
      nationalId: '0081234562',
      name: 'ساسان پارسی',
    ),
    SupporterIdentity(
      depositNumber: '10.234567.2',
      nationalId: '0081234570',
      name: 'سارا قربانی',
    ),
  ];
  SupporterIdentity? _identity(SupporterIdentityInput input) => identities
      .where(
        (item) =>
            item.depositNumber == input.depositNumber &&
            item.nationalId == input.nationalId,
      )
      .firstOrNull;
  @override
  Future<Result<SupporterCatalog>> fetchCatalog() async {
    await Future<void>.delayed(delay);
    return Success(
      SupporterCatalog(
        deposits: [
          for (final deposit in deposits)
            CreditDeposit(
              id: deposit.id,
              number: deposit.number,
              type: deposit.type,
              creditRial: deposit.creditRial - _pendingCredit(deposit),
            ),
        ],
        consentVersion: 'demo-supporter-v1',
      ),
    );
  }

  @override
  Future<Result<SupporterIdentity>> inquire(
    SupporterIdentityInput input,
  ) async {
    await Future<void>.delayed(delay);
    final identity = _identity(input);
    return identity == null
        ? const Err(DataFailure('supporter.recipient.unavailable'))
        : Success(identity);
  }

  @override
  Future<Result<List<SupporterIdentity>>> inquireBatch(
    List<SupporterIdentityInput> inputs,
  ) async {
    await Future<void>.delayed(delay);
    final identities = [for (final input in inputs) _identity(input)];
    return identities.any((item) => item == null)
        ? const Err(DataFailure('supporter.recipient.unavailable'))
        : Success(identities.cast<SupporterIdentity>());
  }

  @override
  Future<Result<SupporterReceipt>> submit(SupporterRequest request) async {
    await Future<void>.delayed(delay);
    final previous = _receipts[request.idempotencyKey];
    if (previous != null) {
      return previous.$1 == request
          ? Success(previous.$2)
          : const Err(DataFailure('supporter.request.identity_changed'));
    }
    final source = deposits
        .where(
          (item) =>
              item.id == request.source.id &&
              item.number == request.source.number &&
              item.type == request.source.type,
        )
        .firstOrNull;
    if (source == null ||
        request.source.creditRial > source.creditRial ||
        request.consentVersion != 'demo-supporter-v1' ||
        request.recipients.isEmpty ||
        request.recipients
                .map((item) => item.identity.depositNumber)
                .toSet()
                .length !=
            request.recipients.length ||
        totalSupporterCredit(request.recipients) > request.source.creditRial ||
        request.recipients.any(
          (item) =>
              !identities.contains(item.identity) ||
              item.identity.depositNumber == request.source.number ||
              item.amountRial < 1000000 ||
              item.amountRial % 1000000 != 0 ||
              item.months < 1 ||
              item.months > 60 ||
              item.mode == SupporterTransferMode.all && item.months != 10,
        )) {
      return const Err(DataFailure('supporter.request.invalid'));
    }
    final pendingTotal = _pendingCredit(source);
    if (pendingTotal + totalSupporterCredit(request.recipients) >
        source.creditRial) {
      return const Err(DataFailure('supporter.credit.insufficient'));
    }
    final receipt = SupporterReceipt(
      trackingId: '${++_serial}',
      createdAt: DateTime.now().toUtc(),
    );
    _receipts[request.idempotencyKey] = (request, receipt);
    requests.record(
      SubmittedRequest(
        trackingId: receipt.trackingId,
        serviceId: 'loan-introduce',
        referenceNumber: request.source.number,
        createdAt: receipt.createdAt,
        itemIds: request.recipients
            .map((item) => item.identity.depositNumber)
            .toList(),
      ),
    );
    return Success(receipt);
  }

  int _pendingCredit(CreditDeposit source) {
    return _receipts.values
        .where(
          (item) =>
              item.$1.source.id == source.id &&
              requests.records.any(
                (record) =>
                    record.trackingId == item.$2.trackingId &&
                    !record.isCancelled,
              ),
        )
        .fold<int>(
          0,
          (total, item) => total + totalSupporterCredit(item.$1.recipients),
        );
  }
}
