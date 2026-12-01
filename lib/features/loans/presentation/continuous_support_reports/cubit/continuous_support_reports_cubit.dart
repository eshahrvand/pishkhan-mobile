import 'package:pishkhan_mobile/core/requests/request_idempotency_key.dart';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:pishkhan_mobile/core/di/injection_container.dart';
import 'package:pishkhan_mobile/core/enums/request_status.dart';
import 'package:pishkhan_mobile/core/result/result.dart';
import 'package:pishkhan_mobile/core/result/failure.dart';
import 'package:pishkhan_mobile/core/presentation/mappers/request_error_message_mapper.dart';

import '../../../domain/entities/continuous_support.dart';
import '../../../domain/usecases/continuous_support_rules.dart';
import '../../../domain/usecases/continuous_support_usecase.dart';
part 'continuous_support_reports_state.dart';
part 'continuous_support_reports_cubit.freezed.dart';

class ContinuousSupportReportsCubit
    extends Cubit<ContinuousSupportReportsState> {
  ContinuousSupportReportsCubit({
    ContinuousSupportReportsState initialState =
        const ContinuousSupportReportsState.initial(),
  }) : super(initialState);
  final fetchContinuousSupportReportsUseCase =
      getIt<FetchContinuousSupportReportsUseCase>();
  final cancelContinuousOccurrenceUseCase =
      getIt<CancelContinuousOccurrenceUseCase>();
  final cancelContinuousPlanUseCase = getIt<CancelContinuousPlanUseCase>();
  Future<void> fetchReports() async {
    emit(state.copyWith(catalogStatus: RequestStatus.loading));
    final result = await fetchContinuousSupportReportsUseCase();
    switch (result) {
      case Err(:final failure):
        emit(
          state.copyWith(
            catalogStatus: RequestStatus.failure,
            failure: failure,
            message: getRequestErrorMessage(failure),
          ),
        );
      case Success(:final data):
        final selected = data.plans
            .where((item) => item.id == state.selectedPlan?.id)
            .firstOrNull;
        emit(
          state.copyWith(
            catalogStatus: RequestStatus.success,
            catalog: data,
            visiblePlans: visibleContinuousPlans(data),
            selectedPlan: selected,
            showOccurrences: state.showOccurrences && selected != null,
            visibleOccurrences: selected == null
                ? []
                : visibleContinuousOccurrences(selected),
          ),
        );
    }
  }

  void selectPlan(ContinuousPlan plan) {
    emit(
      state.copyWith(
        selectedPlan: plan,
        showOccurrences: true,
        visibleOccurrences: visibleContinuousOccurrences(plan),
      ),
    );
  }

  void requestPlanDetails() {
    emit(state.copyWith(effect: ContinuousReportsEffect.details));
  }

  void applyPlanDetailsResult(bool? cancelRequested) {
    if (cancelRequested == true) {
      emit(
        state.copyWith(
          canConfirmPlan: true,
          effect: ContinuousReportsEffect.confirmPlan,
        ),
      );
    }
  }

  void requestOccurrenceCancellation(ContinuousOccurrence occurrence) {
    emit(
      state.copyWith(
        selectedOccurrence: occurrence,
        canConfirmOccurrence: true,
        effect: ContinuousReportsEffect.confirmOccurrence,
      ),
    );
  }

  Future<void> submitOccurrenceCancellation() async {
    var request = ContinuousOccurrenceCancellation(
      plan: state.selectedPlan!,
      occurrence: state.selectedOccurrence!,
      idempotencyKey:
          state.occurrenceRequest?.idempotencyKey ??
          createRequestIdempotencyKey(),
    );
    if (state.occurrenceRequest != null && request != state.occurrenceRequest) {
      request = ContinuousOccurrenceCancellation(
        plan: request.plan,
        occurrence: request.occurrence,
        idempotencyKey: createRequestIdempotencyKey(),
      );
    }
    emit(
      state.copyWith(
        occurrenceStatus: RequestStatus.loading,
        occurrenceRequest: request,
      ),
    );
    final result = await cancelContinuousOccurrenceUseCase(request);
    switch (result) {
      case Err(:final failure):
        emit(
          state.copyWith(
            occurrenceStatus: RequestStatus.failure,
            failure: failure,
            message: getRequestErrorMessage(failure),
          ),
        );
      case Success(:final data):
        final catalog = replaceContinuousPlan(state.catalog!, data);
        emit(
          state.copyWith(
            occurrenceStatus: RequestStatus.success,
            catalog: catalog,
            visiblePlans: visibleContinuousPlans(catalog),
            selectedPlan: data,
            visibleOccurrences: visibleContinuousOccurrences(data),
            canConfirmOccurrence: false,
            effect: ContinuousReportsEffect.closeConfirmation,
          ),
        );
    }
  }

  Future<void> submitPlanCancellation() async {
    var request = ContinuousPlanCancellation(
      plan: state.selectedPlan!,
      idempotencyKey:
          state.planRequest?.idempotencyKey ?? createRequestIdempotencyKey(),
    );
    if (state.planRequest != null && request != state.planRequest) {
      request = ContinuousPlanCancellation(
        plan: request.plan,
        idempotencyKey: createRequestIdempotencyKey(),
      );
    }
    emit(
      state.copyWith(planStatus: RequestStatus.loading, planRequest: request),
    );
    final result = await cancelContinuousPlanUseCase(request);
    switch (result) {
      case Err(:final failure):
        emit(
          state.copyWith(
            planStatus: RequestStatus.failure,
            failure: failure,
            message: getRequestErrorMessage(failure),
          ),
        );
      case Success(:final data):
        final catalog = replaceContinuousPlan(state.catalog!, data);
        emit(
          state.copyWith(
            planStatus: RequestStatus.success,
            catalog: catalog,
            visiblePlans: visibleContinuousPlans(catalog),
            selectedPlan: data,
            visibleOccurrences: visibleContinuousOccurrences(data),
            canConfirmPlan: false,
            effect: ContinuousReportsEffect.closeConfirmation,
          ),
        );
    }
  }

  void requestUnavailable() {
    emit(state.copyWith(effect: ContinuousReportsEffect.unavailable));
  }

  void requestBack() {
    if (state.showOccurrences) {
      emit(state.copyWith(showOccurrences: false));
    } else {
      emit(state.copyWith(effect: ContinuousReportsEffect.back));
    }
  }

  void consumeInteraction() {
    emit(state.copyWith(effect: null));
  }
}
