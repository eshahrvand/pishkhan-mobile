import 'dart:math';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:pishkhan_mobile/core/di/injection_container.dart';
import 'package:pishkhan_mobile/core/enums/request_status.dart';
import 'package:pishkhan_mobile/core/result/result.dart';
import 'package:pishkhan_mobile/core/result/failure.dart';
import 'package:pishkhan_mobile/core/presentation/mappers/request_error_message_mapper.dart';
import 'package:pishkhan_mobile/core/validators/bank_input_normalizer.dart';
import 'package:pishkhan_mobile/core/validators/loan_file_number_validator.dart';
import 'package:pishkhan_mobile/core/validators/national_code_validator.dart';

import '../../../domain/entities/installment_debit.dart';
import '../../../domain/usecases/installment_debit_rules.dart';
import '../../../domain/usecases/installment_debit_usecase.dart';
part 'installment_debit_state.dart';
part 'installment_debit_cubit.freezed.dart';

class InstallmentDebitCubit extends Cubit<InstallmentDebitState> {
  InstallmentDebitCubit({
    InstallmentDebitState initialState = const InstallmentDebitState.initial(),
  }) : super(initialState);
  final fetchInstallmentDebitCatalogUseCase =
      getIt<FetchInstallmentDebitCatalogUseCase>();
  final inquireLoanBackingUseCase = getIt<InquireLoanBackingUseCase>();
  final submitDebitPriorityUseCase = getIt<SubmitDebitPriorityUseCase>();
  final submitLoanBackingUseCase = getIt<SubmitLoanBackingUseCase>();
  Future<void> fetchCatalog() async {
    emit(state.copyWith(catalogStatus: RequestStatus.loading));
    final result = await fetchInstallmentDebitCatalogUseCase();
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
            visibleLoans: debitLoanSummaries(data, state.tab),
          ),
        );
    }
  }

  void selectTab(DebitTab tab) {
    emit(
      state.copyWith(
        tab: tab,
        visibleLoans: debitLoanSummaries(state.catalog!, tab),
      ),
    );
  }

  void selectLoan(DebitLoan loan) {
    emit(
      state.copyWith(
        selectedLoan: loan,
        payerViews: debitPayerViews(loan),
        step: DebitStep.details,
      ),
    );
  }

  void beginEdit() {
    emit(
      state.copyWith(
        step: DebitStep.edit,
        draft: debitPayerViews(
          state.selectedLoan!,
          draft: state.selectedLoan!.payers,
        ),
        termsAccepted: false,
        hasPriorityChanges: false,
        canSubmit: false,
      ),
    );
  }

  bool _canSubmitPriority(bool changed, bool accepted) => changed && accepted;
  void reorderPayers(int oldIndex, int newIndex) {
    final draft = reorderDebitPayers(
      state.selectedLoan!,
      state.draft,
      oldIndex,
      newIndex,
    );
    if (identical(draft, state.draft)) {
      emit(state.copyWith(effect: DebitEffect.invalidMove));
    } else {
      final changed = debitPriorityChanged(state.selectedLoan!, draft);
      emit(
        state.copyWith(
          draft: draft,
          hasPriorityChanges: changed,
          canSubmit: _canSubmitPriority(changed, state.termsAccepted),
        ),
      );
    }
  }

  void requestDelete(DebitPayer payer) {
    emit(state.copyWith(deletingPayer: payer, effect: DebitEffect.deletePayer));
  }

  void applyDeleteConfirmation(bool? confirmed) {
    if (confirmed == true) {
      final draft = debitPayerViews(
        state.selectedLoan!,
        draft: state.draft
            .where((row) => row.payer != state.deletingPayer)
            .map((row) => row.payer)
            .toList(),
      );
      final changed = debitPriorityChanged(state.selectedLoan!, draft);
      emit(
        state.copyWith(
          draft: draft,
          hasPriorityChanges: changed,
          canSubmit: _canSubmitPriority(changed, state.termsAccepted),
        ),
      );
    }
  }

  void requestAdd() {
    emit(
      state.copyWith(
        step: DebitStep.add,
        loanNumber: '',
        nationalId: '',
        inquiry: null,
        isLoanNumberValid: false,
        isLoanNumberError: false,
        isNationalIdValid: false,
        isNationalIdError: false,
        canInquire: false,
        termsAccepted: false,
        canSubmit: false,
      ),
    );
  }

  bool _canInquire(bool loanValid, bool idValid) => loanValid && idValid;
  void updateLoanNumber(String value) {
    final normalized = normalizeBankInputDigits(value);
    final valid = LoanFileNumberValidator.isValid(normalized);
    emit(
      state.copyWith(
        loanNumber: normalized,
        isLoanNumberValid: valid,
        isLoanNumberError: normalized.isNotEmpty && !valid,
        canInquire: _canInquire(valid, state.isNationalIdValid),
        inquiry: null,
        canSubmit: false,
      ),
    );
  }

  void clearLoanNumber() {
    updateLoanNumber('');
  }

  void updateNationalId(String value) {
    final normalized = normalizeBankInputDigits(value);
    final valid = NationalCodeValidator.isValid(normalized);
    emit(
      state.copyWith(
        nationalId: normalized,
        isNationalIdValid: valid,
        isNationalIdError: normalized.isNotEmpty && !valid,
        canInquire: _canInquire(state.isLoanNumberValid, valid),
        inquiry: null,
        canSubmit: false,
      ),
    );
  }

  void clearNationalId() {
    updateNationalId('');
  }

  Future<void> inquireLoan() async {
    emit(state.copyWith(inquiryStatus: RequestStatus.loading));
    final result = await inquireLoanBackingUseCase(
      DebitInquiryInput(
        loanNumber: state.loanNumber,
        nationalId: state.nationalId,
      ),
    );
    switch (result) {
      case Err(:final failure):
        emit(
          state.copyWith(
            inquiryStatus: RequestStatus.failure,
            failure: failure,
            message: getRequestErrorMessage(failure),
          ),
        );
      case Success(:final data):
        emit(
          state.copyWith(
            inquiryStatus: RequestStatus.success,
            inquiry: data,
            requiresNewInquiry: false,
            firstDeposit: null,
            secondChoice: null,
            secondChoices: debitSecondChoices(data.eligibleDeposits, null),
            termsAccepted: false,
          ),
        );
    }
  }

  void selectFirstDeposit(DebitDeposit deposit) {
    emit(
      state.copyWith(
        firstDeposit: deposit,
        secondChoice: state.secondChoice?.deposit == deposit
            ? null
            : state.secondChoice,
        secondChoices: debitSecondChoices(
          state.inquiry!.eligibleDeposits,
          deposit,
        ),
        canSubmit: state.termsAccepted,
      ),
    );
  }

  void selectSecondDeposit(DebitDepositChoice choice) {
    emit(state.copyWith(secondChoice: choice));
  }

  void updateTermsAcceptance(bool accepted) {
    emit(
      state.copyWith(
        termsAccepted: accepted,
        canSubmit: state.step == DebitStep.edit
            ? _canSubmitPriority(state.hasPriorityChanges, accepted)
            : _canSubmitBacking(
                state.inquiry,
                state.firstDeposit,
                accepted,
                state.requiresNewInquiry,
              ),
      ),
    );
  }

  bool _canSubmitBacking(
    DebitBackingInquiry? inquiry,
    DebitDeposit? first,
    bool accepted,
    bool requiresInquiry,
  ) => inquiry != null && first != null && accepted && !requiresInquiry;
  String _requestKey() => List.generate(
    16,
    (_) => Random.secure().nextInt(256).toRadixString(16).padLeft(2, '0'),
  ).join();
  DebitPriorityRequest _priorityRequest(String key) => DebitPriorityRequest(
    loan: state.selectedLoan!,
    orderedPayers: state.draft.map((row) => row.payer).toList(),
    consentVersion: state.catalog!.consentVersion,
    idempotencyKey: key,
  );
  Future<void> submitPriority() async {
    var request = _priorityRequest(
      state.priorityRequest?.idempotencyKey ?? _requestKey(),
    );
    if (state.priorityRequest != null && request != state.priorityRequest) {
      request = _priorityRequest(_requestKey());
    }
    emit(
      state.copyWith(
        priorityStatus: RequestStatus.loading,
        priorityRequest: request,
      ),
    );
    final result = await submitDebitPriorityUseCase(request);
    switch (result) {
      case Err(:final failure):
        emit(
          state.copyWith(
            priorityStatus: RequestStatus.failure,
            failure: failure,
            message: getRequestErrorMessage(failure),
          ),
        );
      case Success(:final data):
        final catalog = replaceDebitLoan(state.catalog!, data.loan);
        emit(
          state.copyWith(
            priorityStatus: RequestStatus.success,
            catalog: catalog,
            visibleLoans: debitLoanSummaries(catalog, state.tab),
            selectedLoan: data.loan,
            payerViews: debitPayerViews(data.loan),
            receipt: data,
            canSubmit: false,
            effect: DebitEffect.receipt,
          ),
        );
    }
  }

  DebitBackingRequest _backingRequest(String key) => DebitBackingRequest(
    inquiry: state.inquiry!,
    first: state.firstDeposit!,
    second: state.secondChoice?.deposit,
    consentVersion: state.catalog!.consentVersion,
    idempotencyKey: key,
  );
  Future<void> submitBacking() async {
    var request = _backingRequest(
      state.backingRequest?.idempotencyKey ?? _requestKey(),
    );
    if (state.backingRequest != null && request != state.backingRequest) {
      request = _backingRequest(_requestKey());
    }
    emit(
      state.copyWith(
        backingStatus: RequestStatus.loading,
        backingRequest: request,
      ),
    );
    final result = await submitLoanBackingUseCase(request);
    switch (result) {
      case Err(:final failure):
        final requiresInquiry = const {
          'debit.inquiry.expired',
          'debit.backing.duplicate',
          'debit.backing.invalid',
          'debit.request.identity_changed',
        }.contains(failure.code);
        emit(
          state.copyWith(
            backingStatus: RequestStatus.failure,
            failure: failure,
            message: getRequestErrorMessage(failure),
            requiresNewInquiry: requiresInquiry,
            canSubmit: _canSubmitBacking(
              state.inquiry,
              state.firstDeposit,
              state.termsAccepted,
              requiresInquiry,
            ),
          ),
        );
      case Success(:final data):
        emit(
          state.copyWith(
            backingStatus: RequestStatus.success,
            receipt: data,
            canSubmit: false,
            effect: DebitEffect.receipt,
          ),
        );
    }
  }

  void requestTerms() {
    emit(
      state.copyWith(
        effect: state.catalog!.terms == null
            ? DebitEffect.termsUnavailable
            : DebitEffect.terms,
      ),
    );
  }

  void requestCopyTracking() {
    emit(state.copyWith(effect: DebitEffect.copyTracking));
  }

  void requestUnavailable() {
    emit(state.copyWith(effect: DebitEffect.unavailable));
  }

  void requestBack() {
    switch (state.step) {
      case DebitStep.overview:
        emit(state.copyWith(effect: DebitEffect.back));
      case DebitStep.details:
        emit(state.copyWith(step: DebitStep.overview));
      case DebitStep.edit:
        if (state.hasPriorityChanges) {
          emit(state.copyWith(effect: DebitEffect.discard));
        } else {
          emit(state.copyWith(step: DebitStep.details));
        }
      case DebitStep.add:
        if (state.loanNumber.isNotEmpty || state.nationalId.isNotEmpty) {
          emit(state.copyWith(effect: DebitEffect.discard));
        } else {
          emit(state.copyWith(step: DebitStep.overview));
        }
    }
  }

  void applyDiscardConfirmation(bool? confirmed) {
    if (confirmed == true) {
      emit(
        state.copyWith(
          step: state.step == DebitStep.edit
              ? DebitStep.details
              : DebitStep.overview,
        ),
      );
    }
  }

  void applyReceiptResult(DebitReceiptAction? result) {
    if (result == DebitReceiptAction.reports) {
      emit(state.copyWith(effect: DebitEffect.reports));
    } else {
      emit(
        state.copyWith(
          step: state.receipt!.operation == DebitOperation.priority
              ? DebitStep.details
              : DebitStep.overview,
        ),
      );
    }
  }

  void consumeInteraction() {
    emit(state.copyWith(effect: null));
  }
}
