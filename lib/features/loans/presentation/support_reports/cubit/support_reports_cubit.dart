import 'dart:math';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:pishkhan_mobile/core/di/injection_container.dart';
import 'package:pishkhan_mobile/core/enums/request_status.dart';
import 'package:pishkhan_mobile/core/result/failure.dart';
import 'package:pishkhan_mobile/core/result/result.dart';
import 'package:pishkhan_mobile/core/presentation/mappers/request_error_message_mapper.dart';

import '../../../domain/entities/support_report.dart';
import '../../../domain/usecases/support_reports_usecase.dart';
part 'support_reports_state.dart';
part 'support_reports_cubit.freezed.dart';

class SupportReportsCubit extends Cubit<SupportReportsState> {
  SupportReportsCubit({
    SupportReportsState initialState = const SupportReportsState.initial(),
  }) : super(initialState);
  final fetchSupportReportsUseCase = getIt<FetchSupportReportsUseCase>();
  final returnSupportCreditUseCase = getIt<ReturnSupportCreditUseCase>();
  Future<void> fetchReports() async {
    emit(state.copyWith(catalogStatus: RequestStatus.loading));
    final result = await fetchSupportReportsUseCase();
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
        emit(
          state.copyWith(
            catalogStatus: RequestStatus.success,
            catalog: data,
            visibleReports: visibleSupportReports(data, state.tab),
          ),
        );
    }
  }

  void selectTab(SupportReportDirection tab) {
    emit(
      state.copyWith(
        tab: tab,
        visibleReports: visibleSupportReports(state.catalog!, tab),
      ),
    );
  }

  void requestReturn(SupportReport report) {
    emit(
      state.copyWith(
        selectedReport: report,
        canConfirmReturn: true,
        effect: SupportReportsEffect.confirmation,
      ),
    );
  }

  Future<void> submitReturn() async {
    final request = state.returnRequest?.report == state.selectedReport
        ? state.returnRequest!
        : SupportReturnRequest(
            report: state.selectedReport!,
            idempotencyKey: List.generate(
              16,
              (_) => Random.secure()
                  .nextInt(256)
                  .toRadixString(16)
                  .padLeft(2, '0'),
            ).join(),
          );
    emit(
      state.copyWith(
        returnStatus: RequestStatus.loading,
        returnRequest: request,
      ),
    );
    final result = await returnSupportCreditUseCase(request);
    switch (result) {
      case Err(:final failure):
        emit(
          state.copyWith(
            returnStatus: RequestStatus.failure,
            failure: failure,
            message: getRequestErrorMessage(failure),
          ),
        );
      case Success(:final data):
        final catalog = replaceSupportReport(state.catalog!, data);
        emit(
          state.copyWith(
            returnStatus: RequestStatus.success,
            catalog: catalog,
            visibleReports: visibleSupportReports(catalog, state.tab),
            canConfirmReturn: false,
            effect: SupportReportsEffect.closeConfirmation,
          ),
        );
    }
  }

  void requestHelp() {
    emit(state.copyWith(effect: SupportReportsEffect.help));
  }

  void requestUnavailable() {
    emit(state.copyWith(effect: SupportReportsEffect.unavailable));
  }

  void requestBack() {
    emit(state.copyWith(effect: SupportReportsEffect.back));
  }

  void consumeInteraction() {
    emit(state.copyWith(effect: null));
  }
}
