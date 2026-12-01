import 'package:pishkhan_mobile/core/result/result.dart';
import 'package:pishkhan_mobile/core/result/failure.dart';

import '../entities/continuous_support.dart';
import '../repositories/continuous_support_repository.dart';
import 'continuous_support_rules.dart';

class FetchContinuousSupportCatalogUseCase {
  const FetchContinuousSupportCatalogUseCase(this.repository);
  final ContinuousSupportRepository repository;
  Future<Result<ContinuousCatalog>> call() async {
    try {
      return await repository.fetchCatalog();
    } catch (_) {
      return const Err(UnexpectedFailure());
    }
  }
}

class InquireContinuousRecipientUseCase {
  const InquireContinuousRecipientUseCase(this.repository);
  final ContinuousSupportRepository repository;
  Future<Result<ContinuousInquiry>> call(ContinuousIdentityInput input) async {
    try {
      final result = await repository.inquire(input);
      return switch (result) {
        Err(:final failure) => Err(failure),
        Success(:final data) =>
          data.input == input &&
                  data.recipient.kind == ContinuousRecipientKind.ordinary &&
                  data.recipient.number == input.depositNumber &&
                  data.recipient.nationalId == input.nationalId
              ? Success(data)
              : const Err(DataFailure('continuous.request.identity_changed')),
      };
    } catch (_) {
      return const Err(UnexpectedFailure());
    }
  }
}

class SubmitContinuousSupportUseCase {
  const SubmitContinuousSupportUseCase(this.repository);
  final ContinuousSupportRepository repository;
  Future<Result<ContinuousReceipt>> call(
    ContinuousSupportRequest request,
  ) async {
    try {
      final result = await repository.submit(request);
      return switch (result) {
        Err(:final failure) => Err(failure),
        Success(:final data) =>
          data.plan.request == request && data.trackingId == data.plan.id
              ? Success(data)
              : const Err(DataFailure('continuous.request.identity_changed')),
      };
    } catch (_) {
      return const Err(UnexpectedFailure());
    }
  }
}

class FetchContinuousSupportReportsUseCase {
  const FetchContinuousSupportReportsUseCase(this.repository);
  final ContinuousSupportRepository repository;
  Future<Result<ContinuousReportCatalog>> call() async {
    try {
      return await repository.fetchReports();
    } catch (_) {
      return const Err(UnexpectedFailure());
    }
  }
}

class CancelContinuousOccurrenceUseCase {
  const CancelContinuousOccurrenceUseCase(this.repository);
  final ContinuousSupportRepository repository;
  Future<Result<ContinuousPlan>> call(
    ContinuousOccurrenceCancellation request,
  ) async {
    try {
      final result = await repository.cancelOccurrence(request);
      return switch (result) {
        Err(:final failure) => Err(failure),
        Success(:final data) =>
          validContinuousOccurrenceCancellation(data, request)
              ? Success(data)
              : const Err(DataFailure('continuous.request.identity_changed')),
      };
    } catch (_) {
      return const Err(UnexpectedFailure());
    }
  }
}

class CancelContinuousPlanUseCase {
  const CancelContinuousPlanUseCase(this.repository);
  final ContinuousSupportRepository repository;
  Future<Result<ContinuousPlan>> call(
    ContinuousPlanCancellation request,
  ) async {
    try {
      final result = await repository.cancelPlan(request);
      return switch (result) {
        Err(:final failure) => Err(failure),
        Success(:final data) =>
          validContinuousPlanCancellation(data, request)
              ? Success(data)
              : const Err(DataFailure('continuous.request.identity_changed')),
      };
    } catch (_) {
      return const Err(UnexpectedFailure());
    }
  }
}
