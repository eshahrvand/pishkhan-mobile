import 'dart:async';

import 'package:pishkhan_mobile/core/di/injection_container.dart';
import 'package:pishkhan_mobile/core/requests/submitted_request_store.dart';
import 'package:pishkhan_mobile/core/result/result.dart';
import 'package:pishkhan_mobile/features/loans/data/repositories/mock_continuous_support_repository.dart';
import 'package:pishkhan_mobile/features/loans/domain/entities/continuous_support.dart';
import 'package:pishkhan_mobile/features/loans/domain/entities/supporter.dart';
import 'package:pishkhan_mobile/features/loans/domain/repositories/continuous_support_repository.dart';
import 'package:pishkhan_mobile/features/loans/presentation/continuous_support/cubit/continuous_support_cubit.dart';

final continuousTestTime = DateTime.utc(2026, 11, 20, 8);

class ContinuousProbe extends MockContinuousSupportRepository {
  ContinuousProbe({bool seeded = true})
    : super(SubmittedRequestStore(), delay: Duration.zero, seedReports: seeded);
  DateTime time = continuousTestTime;
  bool failFetch = false,
      failInquiry = false,
      failSubmit = false,
      loseSubmit = false,
      failOccurrence = false,
      loseOccurrence = false,
      failPlan = false,
      losePlan = false;
  ContinuousInquiry? inquiryReply;
  ContinuousReceipt? submitReply;
  ContinuousPlan? cancellationReply;
  Completer<void>? submitHold, occurrenceHold, planHold;
  final submissions = <ContinuousSupportRequest>[];
  final occurrenceCalls = <ContinuousOccurrenceCancellation>[];
  final planCalls = <ContinuousPlanCancellation>[];
  @override
  DateTime Function() get now =>
      () => time;
  @override
  Future<Result<ContinuousCatalog>> fetchCatalog() async {
    if (failFetch) {
      throw StateError('offline');
    }
    return super.fetchCatalog();
  }

  @override
  Future<Result<ContinuousReportCatalog>> fetchReports() async {
    if (failFetch) {
      throw StateError('offline');
    }
    return super.fetchReports();
  }

  @override
  Future<Result<ContinuousInquiry>> inquire(
    ContinuousIdentityInput input,
  ) async {
    if (failInquiry) {
      throw StateError('offline');
    }
    return inquiryReply == null ? super.inquire(input) : Success(inquiryReply!);
  }

  @override
  Future<Result<ContinuousReceipt>> submit(
    ContinuousSupportRequest request,
  ) async {
    submissions.add(request);
    await submitHold?.future;
    if (failSubmit) {
      throw StateError('offline');
    }
    if (submitReply != null) {
      return Success(submitReply!);
    }
    final result = await super.submit(request);
    if (loseSubmit) {
      loseSubmit = false;
      throw StateError('lost');
    }
    return result;
  }

  @override
  Future<Result<ContinuousPlan>> cancelOccurrence(
    ContinuousOccurrenceCancellation request,
  ) async {
    occurrenceCalls.add(request);
    await occurrenceHold?.future;
    if (failOccurrence) {
      throw StateError('offline');
    }
    if (cancellationReply != null) {
      return Success(cancellationReply!);
    }
    final result = await super.cancelOccurrence(request);
    if (loseOccurrence) {
      loseOccurrence = false;
      throw StateError('lost');
    }
    return result;
  }

  @override
  Future<Result<ContinuousPlan>> cancelPlan(
    ContinuousPlanCancellation request,
  ) async {
    planCalls.add(request);
    await planHold?.future;
    if (failPlan) {
      throw StateError('offline');
    }
    if (cancellationReply != null) {
      return Success(cancellationReply!);
    }
    final result = await super.cancelPlan(request);
    if (losePlan) {
      losePlan = false;
      throw StateError('lost');
    }
    return result;
  }
}

Future<void> installContinuous(ContinuousProbe repository) async {
  configureDependencies();
  await getIt.unregister<ContinuousSupportRepository>();
  getIt.registerSingleton<ContinuousSupportRepository>(repository);
}

void fillContinuousSchedule(ContinuousSupportCubit c, {bool all = false}) {
  if (all) {
    c.selectTransferMode(SupporterTransferMode.all);
  } else {
    c.updateAmount('100000000');
    c.updateMonths('10');
  }
  c.updateCount('12');
  c.requestStartDate();
  c.consumeInteraction();
  c.updateDateDraft('1405/09/01');
  c.applyStartDate();
  c.consumeInteraction();
  c.requestStartTime();
  c.consumeInteraction();
  c.updateTimeDraft('00:00');
  c.applyStartTime();
  c.consumeInteraction();
}

Future<void> ordinaryContinuousIdentity(ContinuousSupportCubit c) async {
  c.selectSource(c.state.catalog!.deposits.first);
  c.updateRecipientDeposit(MockContinuousSupportRepository.ordinary.number);
  c.updateNationalId(MockContinuousSupportRepository.ordinary.nationalId!);
  await c.inquireRecipient();
}

Future<ContinuousReportCatalog> continuousReports(ContinuousProbe r) async =>
    (await r.fetchReports() as Success<ContinuousReportCatalog>).data;
