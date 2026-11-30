import 'package:pishkhan_mobile/core/result/result.dart';
import 'package:pishkhan_mobile/core/result/failure.dart';

import '../entities/installment_debit.dart';
import '../repositories/installment_debit_repository.dart';

class FetchInstallmentDebitCatalogUseCase {
  const FetchInstallmentDebitCatalogUseCase(this.repository);
  final InstallmentDebitRepository repository;
  Future<Result<DebitCatalog>> call() async {
    try {
      return await repository.fetchCatalog();
    } catch (_) {
      return const Err(UnexpectedFailure());
    }
  }
}

class InquireLoanBackingUseCase {
  const InquireLoanBackingUseCase(this.repository);
  final InstallmentDebitRepository repository;
  Future<Result<DebitBackingInquiry>> call(DebitInquiryInput input) async {
    try {
      final result = await repository.inquire(input);
      return switch (result) {
        Err(:final failure) => Err(failure),
        Success(:final data) =>
          data.input == input &&
                  data.loan.number == input.loanNumber &&
                  !data.loan.isMine
              ? Success(data)
              : const Err(DataFailure('debit.inquiry.identity_changed')),
      };
    } catch (_) {
      return const Err(UnexpectedFailure());
    }
  }
}

class SubmitDebitPriorityUseCase {
  const SubmitDebitPriorityUseCase(this.repository);
  final InstallmentDebitRepository repository;
  Future<Result<DebitReceipt>> call(DebitPriorityRequest request) async {
    try {
      final result = await repository.submitPriority(request);
      return switch (result) {
        Err(:final failure) => Err(failure),
        Success(:final data) =>
          data.operation == DebitOperation.priority &&
                  _matchesLoanSnapshot(data.loan, request.loan) &&
                  !data.loan.canEditPriority &&
                  data.loan.pendingPriority ==
                      DebitPendingPriority(
                        orderedIds: request.orderedPayers
                            .map((payer) => payer.id)
                            .toList(),
                        effectiveAt: data.effectiveAt,
                      )
              ? Success(data)
              : const Err(DataFailure('debit.request.identity_changed')),
      };
    } catch (_) {
      return const Err(UnexpectedFailure());
    }
  }
}

class SubmitLoanBackingUseCase {
  const SubmitLoanBackingUseCase(this.repository);
  final InstallmentDebitRepository repository;
  Future<Result<DebitReceipt>> call(DebitBackingRequest request) async {
    try {
      final result = await repository.submitBacking(request);
      return switch (result) {
        Err(:final failure) => Err(failure),
        Success(:final data) =>
          data.operation == DebitOperation.addBacking &&
                  _matchesLoanSnapshot(data.loan, request.inquiry.loan)
              ? Success(data)
              : const Err(DataFailure('debit.request.identity_changed')),
      };
    } catch (_) {
      return const Err(UnexpectedFailure());
    }
  }
}

// Permission/pending flags are the result; financial identity remains bound to
// the exact snapshot submitted by the user.
bool _matchesLoanSnapshot(DebitLoan result, DebitLoan requested) =>
    result.id == requested.id &&
    result.number == requested.number &&
    result.borrowerName == requested.borrowerName &&
    result.isMine == requested.isMine &&
    result.remainingInstallments == requested.remainingInstallments &&
    result.installmentRial == requested.installmentRial &&
    result.revision == requested.revision &&
    result.payers.length == requested.payers.length &&
    List.generate(
      result.payers.length,
      (index) => index,
    ).every((index) => result.payers[index] == requested.payers[index]);
