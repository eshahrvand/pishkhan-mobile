import 'package:pishkhan_mobile/core/requests/submitted_request_store.dart';
import 'package:pishkhan_mobile/core/result/failure.dart';
import 'package:pishkhan_mobile/core/result/result.dart';

import '../../domain/entities/installment_debit.dart';
import '../../domain/repositories/installment_debit_repository.dart';
import '../../domain/usecases/installment_debit_rules.dart';

/// Request-only demo: bank debits/balances are never executed here.
class MockInstallmentDebitRepository implements InstallmentDebitRepository {
  MockInstallmentDebitRepository(
    this.requests, {
    this.now,
    this.delay = const Duration(milliseconds: 250),
  });
  final SubmittedRequestStore requests;
  final DateTime Function()? now;
  final Duration delay;
  List<DebitLoan>? _loans;
  int _serial = 523456788;
  int _inquirySerial = 0;
  final Map<String, DebitBackingInquiry> _inquiries = {};
  final Map<String, (Object, DebitReceipt)> _receipts = {};
  final Map<String, DateTime> _lastPriorityDay = {};
  final Map<String, (DebitPriorityRequest, DebitReceipt)> _priorities = {};
  final Map<String, (DebitBackingRequest, DebitReceipt)> _additions = {};
  final Set<String> _applied = {};
  static const ownDeposits = [
    DebitDeposit(number: '10.12345678.1', kind: DebitDepositKind.current),
    DebitDeposit(number: '10.12345678.2', kind: DebitDepositKind.interestFree),
    DebitDeposit(number: '10.12345678.7', kind: DebitDepositKind.current),
    DebitDeposit(number: '10.12345678.8', kind: DebitDepositKind.interestFree),
  ];
  static const borrowerNationalId = '0081234562';
  static const consentVersion = 'demo-debit-v1';
  List<DebitLoan> _seed() {
    DebitPayer mine(String id, int index) => DebitPayer(
      id: id,
      name: 'فروغ فتحی',
      isMine: true,
      isBorrower: true,
      deposits: [ownDeposits[index]],
    );
    return [
      for (var index = 1; index <= 2; index++)
        DebitLoan(
          id: 'my-$index',
          number: '10-123-12345678-$index',
          borrowerName: 'فروغ فتحی',
          isMine: true,
          remainingInstallments: 4,
          installmentRial: 50000000,
          revision: 1,
          payers: [
            mine('my-$index-own-1', 0),
            DebitPayer(
              id: 'my-$index-ali',
              name: 'علی راد',
              isMine: false,
              isBorrower: false,
              deposits: const [
                DebitDeposit(
                  number: '10.22345678.1',
                  kind: DebitDepositKind.current,
                ),
                DebitDeposit(
                  number: '10.22345678.2',
                  kind: DebitDepositKind.interestFree,
                ),
              ],
            ),
            DebitPayer(
              id: 'my-$index-saman',
              name: 'سامان پارسی',
              isMine: false,
              isBorrower: false,
              deposits: const [
                DebitDeposit(
                  number: '10.32345678.1',
                  kind: DebitDepositKind.current,
                ),
              ],
            ),
            mine('my-$index-own-2', 1),
          ],
        ),
      for (var index = 1; index <= 3; index++)
        DebitLoan(
          id: 'other-$index',
          number: '10-123-22345678-$index',
          borrowerName: index == 2 ? 'الهام غریبی' : 'بهار مبارک',
          isMine: false,
          remainingInstallments: 4,
          installmentRial: 50000000,
          revision: 1,
          payers: [
            if (index != 3)
              DebitPayer(
                id: 'other-$index-own-1',
                name: 'فروغ فتحی',
                isMine: true,
                isBorrower: false,
                deposits: [ownDeposits[0]],
              ),
            DebitPayer(
              id: 'other-$index-borrower-1',
              name: index == 2 ? 'الهام غریبی' : 'بهار مبارک',
              isMine: false,
              isBorrower: true,
              deposits: const [
                DebitDeposit(
                  number: '10.42345678.6',
                  kind: DebitDepositKind.current,
                ),
              ],
            ),
            DebitPayer(
              id: 'other-$index-fixed-1',
              name: 'الهام غریبی',
              isMine: false,
              isBorrower: false,
              deposits: const [
                DebitDeposit(
                  number: '10.52345678.3',
                  kind: DebitDepositKind.current,
                ),
              ],
            ),
            DebitPayer(
              id: 'other-$index-fixed-2',
              name: 'الهام غریبی',
              isMine: false,
              isBorrower: false,
              deposits: const [
                DebitDeposit(
                  number: '10.52345678.4',
                  kind: DebitDepositKind.interestFree,
                ),
              ],
            ),
            if (index != 3)
              DebitPayer(
                id: 'other-$index-own-2',
                name: 'فروغ فتحی',
                isMine: true,
                isBorrower: false,
                deposits: [ownDeposits[1]],
              ),
            DebitPayer(
              id: 'other-$index-borrower-2',
              name: index == 2 ? 'الهام غریبی' : 'بهار مبارک',
              isMine: false,
              isBorrower: true,
              deposits: const [
                DebitDeposit(
                  number: '10.42345678.5',
                  kind: DebitDepositKind.interestFree,
                ),
              ],
            ),
          ],
        ),
    ];
  }

  DateTime _time() => (now?.call() ?? DateTime.now()).toUtc();
  bool _active(String trackingId) => requests.records.any(
    (record) => record.trackingId == trackingId && !record.isCancelled,
  );
  DebitLoan _withPayers(DebitLoan loan, List<DebitPayer> payers) => DebitLoan(
    id: loan.id,
    number: loan.number,
    borrowerName: loan.borrowerName,
    isMine: loan.isMine,
    remainingInstallments: loan.remainingInstallments,
    installmentRial: loan.installmentRial,
    revision: loan.revision + 1,
    payers: payers,
  );
  void _synchronize(DateTime time) {
    _loans ??= _seed();
    for (final (request, receipt) in _priorities.values) {
      if (!_applied.contains(receipt.trackingId) &&
          _active(receipt.trackingId) &&
          !time.isBefore(receipt.effectiveAt)) {
        final loan = _loans!.singleWhere((item) => item.id == request.loan.id);
        final ids = request.orderedPayers.map((payer) => payer.id).toSet();
        // Additions accepted after this snapshot are retained after its ordered batch.
        final payers = [
          ...request.orderedPayers,
          ...loan.payers.where(
            (payer) =>
                !request.loan.payers.contains(payer) && !ids.contains(payer.id),
          ),
        ];
        _loans = [
          for (final item in _loans!)
            item.id == loan.id ? _withPayers(loan, payers) : item,
        ];
        _applied.add(receipt.trackingId);
      }
    }
    for (final (request, receipt) in _additions.values) {
      if (!_applied.contains(receipt.trackingId) &&
          _active(receipt.trackingId) &&
          !time.isBefore(receipt.effectiveAt)) {
        final loan = _loans!.singleWhere(
          (item) => item.id == request.inquiry.loan.id,
        );
        final additions = [
          request.first,
          if (request.second != null) request.second!,
        ];
        final payers = [
          ...loan.payers,
          for (var i = 0; i < additions.length; i++)
            DebitPayer(
              id: '${receipt.trackingId}-$i',
              name: 'فروغ فتحی',
              isMine: true,
              isBorrower: false,
              deposits: [additions[i]],
            ),
        ];
        _loans = [
          for (final item in _loans!)
            item.id == loan.id ? _withPayers(loan, payers) : item,
        ];
        _applied.add(receipt.trackingId);
      }
    }
  }

  DebitLoan _view(DebitLoan loan, DateTime time) {
    final pending = _priorities.values
        .where(
          (entry) =>
              entry.$1.loan.id == loan.id &&
              _active(entry.$2.trackingId) &&
              time.isBefore(entry.$2.effectiveAt),
        )
        .firstOrNull;
    return DebitLoan(
      id: loan.id,
      number: loan.number,
      borrowerName: loan.borrowerName,
      isMine: loan.isMine,
      remainingInstallments: loan.remainingInstallments,
      installmentRial: loan.installmentRial,
      revision: loan.revision,
      payers: loan.payers,
      canEditPriority: _lastPriorityDay[loan.id] != debitBankDay(time),
      pendingPriority: pending == null
          ? null
          : DebitPendingPriority(
              orderedIds: pending.$1.orderedPayers
                  .map((payer) => payer.id)
                  .toList(),
              effectiveAt: pending.$2.effectiveAt,
            ),
    );
  }

  @override
  Future<Result<DebitCatalog>> fetchCatalog() async {
    await Future<void>.delayed(delay);
    final time = _time();
    _synchronize(time);
    return Success(
      DebitCatalog(
        loans: [for (final loan in _loans!) _view(loan, time)],
        bankTime: time,
        consentVersion: consentVersion,
      ),
    );
  }

  Set<String> _usedDeposits(DebitLoan loan) {
    final used = loan.payers
        .expand((payer) => payer.deposits)
        .map((deposit) => deposit.number)
        .toSet();
    for (final (request, receipt) in _additions.values) {
      if (request.inquiry.loan.id == loan.id &&
          _active(receipt.trackingId) &&
          !_applied.contains(receipt.trackingId)) {
        used.add(request.first.number);
        if (request.second != null) used.add(request.second!.number);
      }
    }
    return used;
  }

  @override
  Future<Result<DebitBackingInquiry>> inquire(DebitInquiryInput input) async {
    await Future<void>.delayed(delay);
    final time = _time();
    _synchronize(time);
    final loan = _loans!
        .where((item) => item.number == input.loanNumber && !item.isMine)
        .firstOrNull;
    if (loan == null ||
        input.nationalId !=
            (loan.id == 'other-2' ? '0081234570' : borrowerNationalId)) {
      return const Err(DataFailure('debit.inquiry.unavailable'));
    }
    final used = _usedDeposits(loan);
    final inquiry = DebitBackingInquiry(
      input: input,
      loan: _view(loan, time),
      eligibleDeposits: ownDeposits
          .where((deposit) => !used.contains(deposit.number))
          .toList(),
      token: 'demo-debit-inquiry-${++_inquirySerial}',
      expiresAt: time.add(const Duration(minutes: 10)),
    );
    _inquiries[inquiry.token] = inquiry;
    return Success(inquiry);
  }

  @override
  Future<Result<DebitReceipt>> submitPriority(
    DebitPriorityRequest request,
  ) async {
    await Future<void>.delayed(delay);
    final previous = _receipts[request.idempotencyKey];
    if (previous != null) {
      return previous.$1 == request
          ? Success(previous.$2)
          : const Err(DataFailure('debit.request.identity_changed'));
    }
    final time = _time();
    _synchronize(time);
    final loan = _loans!
        .where((item) => item.id == request.loan.id)
        .firstOrNull;
    if (loan == null || request.consentVersion != consentVersion) {
      return const Err(DataFailure('debit.request.identity_changed'));
    }
    if (_lastPriorityDay[loan.id] == debitBankDay(time)) {
      return const Err(DataFailure('debit.priority.daily_limit'));
    }
    if (request.loan != _view(loan, time)) {
      return const Err(DataFailure('debit.request.identity_changed'));
    }
    if (!isDebitOrderAllowed(loan, request.orderedPayers) ||
        !debitPriorityChanged(
          loan,
          debitPayerViews(loan, draft: request.orderedPayers),
        )) {
      return const Err(DataFailure('debit.priority.invalid'));
    }
    final receipt = DebitReceipt(
      trackingId: '${++_serial}',
      operation: DebitOperation.priority,
      loan: loan,
      createdAt: time,
      effectiveAt: debitNextBankDay(time),
    );
    _priorities[receipt.trackingId] = (request, receipt);
    _lastPriorityDay[loan.id] = debitBankDay(time);
    requests.record(
      SubmittedRequest(
        trackingId: receipt.trackingId,
        serviceId: 'loan-deposit',
        referenceNumber: loan.number,
        createdAt: time,
        effectiveAt: receipt.effectiveAt,
        itemIds: request.orderedPayers.map((payer) => payer.id).toList(),
      ),
    );
    final canonical = DebitReceipt(
      trackingId: receipt.trackingId,
      operation: receipt.operation,
      loan: _view(loan, time),
      createdAt: time,
      effectiveAt: receipt.effectiveAt,
    );
    _receipts[request.idempotencyKey] = (request, canonical);
    return Success(canonical);
  }

  @override
  Future<Result<DebitReceipt>> submitBacking(
    DebitBackingRequest request,
  ) async {
    await Future<void>.delayed(delay);
    final previous = _receipts[request.idempotencyKey];
    if (previous != null) {
      return previous.$1 == request
          ? Success(previous.$2)
          : const Err(DataFailure('debit.request.identity_changed'));
    }
    final time = _time();
    _synchronize(time);
    final inquiry = _inquiries[request.inquiry.token];
    if (inquiry != request.inquiry ||
        request.consentVersion != consentVersion ||
        !time.isBefore(request.inquiry.expiresAt)) {
      return const Err(DataFailure('debit.inquiry.expired'));
    }
    final loan = _loans!
        .where((item) => item.id == inquiry!.loan.id)
        .firstOrNull;
    if (loan == null || loan.revision != inquiry!.loan.revision) {
      return const Err(DataFailure('debit.inquiry.expired'));
    }
    final deposits = [
      request.first,
      if (request.second != null) request.second!,
    ];
    if (deposits.toSet().length != deposits.length ||
        !deposits.every(inquiry.eligibleDeposits.contains)) {
      return const Err(DataFailure('debit.backing.invalid'));
    }
    final used = _usedDeposits(loan);
    if (deposits.any((deposit) => used.contains(deposit.number))) {
      return const Err(DataFailure('debit.backing.duplicate'));
    }
    final receipt = DebitReceipt(
      trackingId: '${++_serial}',
      operation: DebitOperation.addBacking,
      loan: _view(loan, time),
      createdAt: time,
      effectiveAt: debitNextBankDay(time),
    );
    _additions[receipt.trackingId] = (request, receipt);
    _receipts[request.idempotencyKey] = (request, receipt);
    requests.record(
      SubmittedRequest(
        trackingId: receipt.trackingId,
        serviceId: 'loan-deposit',
        referenceNumber: loan.number,
        createdAt: time,
        effectiveAt: receipt.effectiveAt,
        itemIds: deposits.map((deposit) => deposit.number).toList(),
      ),
    );
    return Success(receipt);
  }
}
