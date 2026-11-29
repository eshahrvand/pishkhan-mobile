import 'package:pishkhan_mobile/features/loans/domain/entities/loan_details.dart';

import 'dart:math';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:pishkhan_mobile/core/di/injection_container.dart';
import 'package:pishkhan_mobile/core/enums/request_status.dart';
import 'package:pishkhan_mobile/core/presentation/mappers/request_error_message_mapper.dart';
import 'package:pishkhan_mobile/core/result/failure.dart';
import 'package:pishkhan_mobile/core/result/result.dart';

import '../../../domain/entities/loan_deferral.dart';
import '../../../domain/usecases/loan_deferral_usecase.dart';

part 'loan_deferral_state.dart';
part 'loan_deferral_cubit.freezed.dart';

class LoanDeferralCubit extends Cubit<LoanDeferralState> {
  LoanDeferralCubit({
    LoanDeferralState initialState = const LoanDeferralState.initial(),
    this.initialLoanNumber,
  }) : super(initialState);
  final String? initialLoanNumber;
  final fetchLoanDeferralCatalogUseCase =
      getIt<FetchLoanDeferralCatalogUseCase>();
  final submitLoanDeferralUseCase = getIt<SubmitLoanDeferralUseCase>();

  Future<void> fetchLoans() async {
    emit(state.copyWith(catalogStatus: RequestStatus.loading));
    final result = await fetchLoanDeferralCatalogUseCase();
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
            loan: _resolveLoan(data),
            canSubmit: _canSubmit(_resolveLoan(data), state.termsAccepted),
          ),
        );
    }
  }

  LoanDetails? _resolveLoan(LoanDeferralCatalog catalog) => catalog.loans
      .where((loan) => loan.number == (state.loan?.number ?? initialLoanNumber))
      .firstOrNull;

  void selectLoan(LoanDetails loan) {
    emit(
      state.copyWith(
        loan: loan,
        canSubmit: _canSubmit(loan, state.termsAccepted),
      ),
    );
  }

  void updateTermsAcceptance(bool accepted) {
    emit(
      state.copyWith(
        termsAccepted: accepted,
        canSubmit: _canSubmit(state.loan, accepted),
      ),
    );
  }

  bool _canSubmit(LoanDetails? loan, bool accepted) => loan != null && accepted;

  void requestDetails(LoanDetails loan) {
    emit(state.copyWith(detailsLoan: loan, effect: LoanDeferralEffect.details));
  }

  void requestConfirmation() {
    var request = _createRequest(state.confirmedRequest?.idempotencyKey);
    if (state.confirmedRequest != null && request != state.confirmedRequest) {
      request = _createRequest(null);
    }
    emit(
      state.copyWith(
        confirmedRequest: request,
        effect: LoanDeferralEffect.confirmation,
      ),
    );
  }

  LoanDeferralRequest _createRequest(String? key) => LoanDeferralRequest(
    loan: state.loan!,
    consentVersion: state.catalog!.consentVersion,
    maximumInstallments: state.catalog!.maximumInstallments,
    idempotencyKey:
        key ??
        List.generate(
          16,
          (_) => Random.secure().nextInt(256).toRadixString(16).padLeft(2, '0'),
        ).join(),
  );

  Future<void> submitDeferral() async {
    emit(state.copyWith(submissionStatus: RequestStatus.loading));
    final result = await submitLoanDeferralUseCase(state.confirmedRequest!);
    switch (result) {
      case Err(:final failure):
        emit(
          state.copyWith(
            submissionStatus: RequestStatus.failure,
            failure: failure,
            message: getRequestErrorMessage(failure),
          ),
        );
      case Success(:final data):
        emit(
          state.copyWith(
            submissionStatus: RequestStatus.success,
            receipt: data,
            canSubmit: false,
          ),
        );
    }
  }

  void applyConfirmationResult(bool? completed) {
    if (completed == true) {
      emit(state.copyWith(effect: LoanDeferralEffect.receipt));
    }
  }

  void applyReceiptResult(LoanDeferralReceiptAction? action) {
    emit(
      state.copyWith(
        effect: action == LoanDeferralReceiptAction.reports
            ? LoanDeferralEffect.reports
            : LoanDeferralEffect.home,
      ),
    );
  }

  void requestCopyTracking() {
    emit(state.copyWith(effect: LoanDeferralEffect.copyTracking));
  }

  void requestTerms() {
    emit(
      state.copyWith(
        effect: state.catalog?.terms == null
            ? LoanDeferralEffect.termsUnavailable
            : LoanDeferralEffect.terms,
      ),
    );
  }

  void requestHelp() {
    emit(state.copyWith(effect: LoanDeferralEffect.help));
  }

  void requestUnavailable() {
    emit(state.copyWith(effect: LoanDeferralEffect.unavailable));
  }

  void requestBack() {
    emit(
      state.copyWith(
        effect: state.loan != null || state.termsAccepted
            ? LoanDeferralEffect.confirmExit
            : LoanDeferralEffect.back,
      ),
    );
  }

  void applyExitConfirmation(bool? confirmed) {
    if (confirmed == true) {
      emit(state.copyWith(effect: LoanDeferralEffect.back));
    }
  }

  void consumeInteraction() {
    emit(state.copyWith(effect: null));
  }
}
