import 'dart:math';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:pishkhan_mobile/core/di/injection_container.dart';
import 'package:pishkhan_mobile/core/enums/request_status.dart';
import 'package:pishkhan_mobile/core/presentation/mappers/request_error_message_mapper.dart';
import 'package:pishkhan_mobile/core/result/failure.dart';
import 'package:pishkhan_mobile/core/result/result.dart';

import '../../../domain/entities/loan_correction.dart';
import '../../../domain/usecases/loan_correction_usecase.dart';

part 'loan_correction_state.dart';
part 'loan_correction_cubit.freezed.dart';

class LoanCorrectionCubit extends Cubit<LoanCorrectionState> {
  LoanCorrectionCubit({
    LoanCorrectionState initialState = const LoanCorrectionState.initial(),
    this.initialLoanNumber,
  }) : super(initialState);
  final String? initialLoanNumber;
  final fetchLoanCorrectionCatalogUseCase =
      getIt<FetchLoanCorrectionCatalogUseCase>();
  final submitLoanCorrectionUseCase = getIt<SubmitLoanCorrectionUseCase>();

  Future<void> fetchPayments() async {
    emit(state.copyWith(catalogStatus: RequestStatus.loading));
    final result = await fetchLoanCorrectionCatalogUseCase();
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
            selectedPayments: _resolveSelection(data),
            showFooter: data.payments.isNotEmpty,
            canSubmit: _canSubmit(_resolveSelection(data), state.termsAccepted),
          ),
        );
    }
  }

  List<CorrectablePayment> _resolveSelection(LoanCorrectionCatalog catalog) =>
      catalog.payments
          .where(
            (payment) =>
                state.selectedPayments.contains(payment) ||
                (state.catalog == null &&
                    payment.loan.number == initialLoanNumber),
          )
          .toList();

  void togglePayment(CorrectablePayment payment) {
    final selected = state.selectedPayments.contains(payment)
        ? state.selectedPayments.where((item) => item != payment).toList()
        : [...state.selectedPayments, payment];
    emit(
      state.copyWith(
        selectedPayments: selected,
        canSubmit: _canSubmit(selected, state.termsAccepted),
      ),
    );
  }

  void updateTermsAcceptance(bool accepted) {
    emit(
      state.copyWith(
        termsAccepted: accepted,
        canSubmit: _canSubmit(state.selectedPayments, accepted),
      ),
    );
  }

  bool _canSubmit(List<CorrectablePayment> payments, bool accepted) =>
      payments.isNotEmpty && accepted;

  LoanCorrectionRequest _createRequest(String? key) => LoanCorrectionRequest(
    payments: state.catalog!.payments
        .where(state.selectedPayments.contains)
        .toList(),
    consentVersion: state.catalog!.consentVersion,
    idempotencyKey:
        key ??
        List.generate(
          16,
          (_) => Random.secure().nextInt(256).toRadixString(16).padLeft(2, '0'),
        ).join(),
  );

  Future<void> submitCorrections() async {
    var request = _createRequest(state.request?.idempotencyKey);
    if (state.request != null && request != state.request) {
      request = _createRequest(null);
    }
    emit(
      state.copyWith(submissionStatus: RequestStatus.loading, request: request),
    );
    final result = await submitLoanCorrectionUseCase(request);
    switch (result) {
      case Err(:final failure):
        emit(
          state.copyWith(
            submissionStatus: RequestStatus.failure,
            failure: failure,
            message: getRequestErrorMessage(failure),
          ),
        );
      case Success(data: LoanCorrectionReceipt receipt):
        emit(
          state.copyWith(
            submissionStatus: RequestStatus.success,
            receipt: receipt,
            canSubmit: false,
            effect: LoanCorrectionEffect.receipt,
          ),
        );
      case Success(data: LoanCorrectionBlocked blocked):
        emit(
          state.copyWith(
            submissionStatus: RequestStatus.success,
            activeRequestNumber: blocked.activeRequestNumber,
            effect: LoanCorrectionEffect.blocked,
          ),
        );
    }
  }

  void requestDetails(CorrectablePayment payment) {
    emit(
      state.copyWith(
        detailsPayment: payment,
        effect: LoanCorrectionEffect.details,
      ),
    );
  }

  void requestTerms() {
    emit(
      state.copyWith(
        effect: state.catalog?.terms == null
            ? LoanCorrectionEffect.termsUnavailable
            : LoanCorrectionEffect.terms,
      ),
    );
  }

  void requestHelp() {
    emit(state.copyWith(effect: LoanCorrectionEffect.help));
  }

  void requestUnavailable() {
    emit(state.copyWith(effect: LoanCorrectionEffect.unavailable));
  }

  void requestCopyTracking() {
    emit(state.copyWith(effect: LoanCorrectionEffect.copyTracking));
  }

  void applyReceiptResult(LoanCorrectionResultAction? action) {
    emit(
      state.copyWith(
        effect: action == LoanCorrectionResultAction.reports
            ? LoanCorrectionEffect.reports
            : LoanCorrectionEffect.home,
      ),
    );
  }

  void applyBlockedResult(LoanCorrectionResultAction? action) {
    if (action == LoanCorrectionResultAction.activeRequest) {
      emit(state.copyWith(effect: LoanCorrectionEffect.activeRequest));
    }
  }

  void requestBack() {
    emit(
      state.copyWith(
        effect: state.selectedPayments.isNotEmpty || state.termsAccepted
            ? LoanCorrectionEffect.confirmExit
            : LoanCorrectionEffect.back,
      ),
    );
  }

  void applyExitConfirmation(bool? confirmed) {
    if (confirmed == true) {
      emit(state.copyWith(effect: LoanCorrectionEffect.back));
    }
  }

  void consumeInteraction() {
    emit(state.copyWith(effect: null));
  }
}
