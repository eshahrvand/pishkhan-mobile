import 'package:pishkhan_mobile/core/requests/request_idempotency_key.dart';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:pishkhan_mobile/core/di/injection_container.dart';
import 'package:pishkhan_mobile/core/enums/request_status.dart';
import 'package:pishkhan_mobile/core/result/result.dart';
import 'package:pishkhan_mobile/core/result/failure.dart';
import 'package:pishkhan_mobile/core/presentation/mappers/request_error_message_mapper.dart';
import 'package:pishkhan_mobile/core/validators/bank_input_normalizer.dart';
import 'package:pishkhan_mobile/core/validators/national_code_validator.dart';
import 'package:pishkhan_mobile/core/validators/jalali_date_parser.dart';

import '../../../domain/entities/continuous_support.dart';
import '../../../domain/entities/deposit_credit.dart';
import '../../../domain/entities/supporter.dart';
import '../../../domain/usecases/continuous_support_rules.dart';
import '../../../domain/usecases/continuous_support_usecase.dart';
part 'continuous_support_state.dart';
part 'continuous_support_cubit.freezed.dart';

class ContinuousSupportCubit extends Cubit<ContinuousSupportState> {
  ContinuousSupportCubit({
    ContinuousSupportState initialState =
        const ContinuousSupportState.initial(),
  }) : super(initialState);
  final fetchContinuousSupportCatalogUseCase =
      getIt<FetchContinuousSupportCatalogUseCase>();
  final inquireContinuousRecipientUseCase =
      getIt<InquireContinuousRecipientUseCase>();
  final submitContinuousSupportUseCase =
      getIt<SubmitContinuousSupportUseCase>();
  Future<void> fetchCatalog() async {
    emit(state.copyWith(catalogStatus: RequestStatus.loading));
    final result = await fetchContinuousSupportCatalogUseCase();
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
          state.copyWith(catalogStatus: RequestStatus.success, catalog: data),
        );
    }
  }

  bool _isRecipientDepositValid(
    String deposit,
    bool formatValid,
    CreditDeposit? source,
  ) => formatValid && deposit != source?.number;
  bool _canInquire(
    CreditDeposit? source,
    String deposit,
    bool depositValid,
    bool nationalValid,
  ) =>
      source != null &&
      nationalValid &&
      _isRecipientDepositValid(deposit, depositValid, source);
  bool _canIdentity(CreditDeposit? source, ContinuousRecipient? recipient) =>
      source != null && recipient != null;
  void selectSource(CreditDeposit source) {
    final valid = _isRecipientDepositValid(
      state.recipientDeposit,
      state.isDepositValid,
      source,
    );
    emit(
      state.copyWith(
        source: source,
        inquiry: null,
        recipient: state.recipientKind == ContinuousRecipientKind.ordinary
            ? null
            : state.recipient,
        isDepositError: state.recipientDeposit.isNotEmpty && !valid,
        canInquire: _canInquire(
          source,
          state.recipientDeposit,
          state.isDepositValid,
          state.isNationalIdValid,
        ),
        canContinue:
            state.recipientKind == ContinuousRecipientKind.organization &&
            state.recipient != null,
      ),
    );
  }

  void selectRecipientKind(ContinuousRecipientKind kind) {
    emit(
      state.copyWith(
        recipientKind: kind,
        recipient: null,
        inquiry: null,
        mode: kind == ContinuousRecipientKind.organization
            ? SupporterTransferMode.all
            : SupporterTransferMode.amount,
        canContinue: false,
      ),
    );
  }

  void selectOrganization(ContinuousRecipient recipient) {
    emit(
      state.copyWith(
        recipient: recipient,
        canContinue: _canIdentity(state.source, recipient),
      ),
    );
  }

  void updateRecipientDeposit(String input) {
    final value = normalizeBankInputDigits(input);
    final valid = isSupporterDepositValid(value);
    emit(
      state.copyWith(
        recipientDeposit: value,
        isDepositValid: valid,
        isDepositError:
            value.isNotEmpty &&
            !_isRecipientDepositValid(value, valid, state.source),
        inquiry: null,
        recipient: null,
        canInquire: _canInquire(
          state.source,
          value,
          valid,
          state.isNationalIdValid,
        ),
        canContinue: false,
      ),
    );
  }

  void clearRecipientDeposit() {
    updateRecipientDeposit('');
  }

  void updateNationalId(String input) {
    final value = normalizeBankInputDigits(input);
    final valid = NationalCodeValidator.isValid(value);
    emit(
      state.copyWith(
        nationalId: value,
        isNationalIdValid: valid,
        isNationalIdError: value.isNotEmpty && !valid,
        inquiry: null,
        recipient: null,
        canInquire: _canInquire(
          state.source,
          state.recipientDeposit,
          state.isDepositValid,
          valid,
        ),
        canContinue: false,
      ),
    );
  }

  void clearNationalId() {
    updateNationalId('');
  }

  Future<void> inquireRecipient() async {
    emit(state.copyWith(inquiryStatus: RequestStatus.loading));
    final result = await inquireContinuousRecipientUseCase(
      ContinuousIdentityInput(
        source: state.source!,
        depositNumber: state.recipientDeposit,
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
            recipient: data.recipient,
            canContinue: true,
          ),
        );
    }
  }

  bool _canSchedule(
    SupporterTransferMode mode,
    int? amount,
    int? months,
    bool scheduleValid,
  ) =>
      (mode == SupporterTransferMode.all || amount != null && months != null) &&
      scheduleValid;

  bool _hasScheduleError(ContinuousSchedule? schedule, bool valid) =>
      schedule != null && !valid;
  void continueStep() {
    switch (state.step) {
      case ContinuousStep.identity:
        emit(
          state.copyWith(
            step: ContinuousStep.schedule,
            stepNumber: 2,
            canContinue: _canSchedule(
              state.mode,
              state.amountRial,
              state.months,
              state.isScheduleValid,
            ),
          ),
        );
      case ContinuousStep.schedule:
        emit(
          state.copyWith(
            step: ContinuousStep.review,
            stepNumber: 3,
            termsAccepted: false,
            canSubmit: false,
          ),
        );
      case ContinuousStep.review:
        break;
    }
  }

  void selectTransferMode(SupporterTransferMode mode) {
    emit(
      state.copyWith(
        mode: mode,
        canContinue: _canSchedule(
          mode,
          state.amountRial,
          state.months,
          state.isScheduleValid,
        ),
      ),
    );
  }

  void updateAmount(String input) {
    final value = normalizeBankInputDigits(input);
    final parsed = continuousAmount(value);
    final valid = continuousIntegerValid(
      parsed,
      state.catalog!.minimumRial,
      state.catalog!.maximumRial,
    );
    emit(
      state.copyWith(
        amountInput: value,
        amountRial: valid ? parsed : null,
        isAmountError: value.isNotEmpty && !valid,
        millionTomans: valid ? parsed! / 10000000 : 0,
        canContinue: _canSchedule(
          state.mode,
          valid ? parsed : null,
          state.months,
          state.isScheduleValid,
        ),
      ),
    );
  }

  void updateMonths(String input) {
    final value = normalizeBankInputDigits(input);
    final parsed = continuousInteger(value);
    final valid = continuousIntegerValid(
      parsed,
      1,
      state.catalog!.maximumMonths,
    );
    emit(
      state.copyWith(
        monthsInput: value,
        months: valid ? parsed : null,
        isMonthsError: value.isNotEmpty && !valid,
        canContinue: _canSchedule(
          state.mode,
          state.amountRial,
          valid ? parsed : null,
          state.isScheduleValid,
        ),
      ),
    );
  }

  void updateInterval(String input) {
    final value = normalizeBankInputDigits(input);
    final parsed = continuousInteger(value);
    final valid = continuousIntegerValid(
      parsed,
      1,
      state.catalog!.maximumIntervalDays,
    );
    final schedule = continuousSchedule(
      date: state.startDate,
      minutes: state.startMinutes,
      interval: valid ? parsed : null,
      count: state.count,
    );
    final scheduleValid = continuousScheduleValid(
      schedule,
      state.catalog!.bankTime,
    );
    emit(
      state.copyWith(
        intervalInput: value,
        intervalDays: valid ? parsed : null,
        isIntervalError: value.isNotEmpty && !valid,
        schedule: schedule,
        isScheduleValid: scheduleValid,
        isScheduleError: _hasScheduleError(schedule, scheduleValid),
        canContinue: _canSchedule(
          state.mode,
          state.amountRial,
          state.months,
          scheduleValid,
        ),
      ),
    );
  }

  void updateCount(String input) {
    final value = normalizeBankInputDigits(input);
    final parsed = continuousInteger(value);
    final valid = continuousIntegerValid(
      parsed,
      1,
      state.catalog!.maximumCount,
    );
    final schedule = continuousSchedule(
      date: state.startDate,
      minutes: state.startMinutes,
      interval: state.intervalDays,
      count: valid ? parsed : null,
    );
    final scheduleValid = continuousScheduleValid(
      schedule,
      state.catalog!.bankTime,
    );
    emit(
      state.copyWith(
        countInput: value,
        count: valid ? parsed : null,
        isCountError: value.isNotEmpty && !valid,
        schedule: schedule,
        isScheduleValid: scheduleValid,
        isScheduleError: _hasScheduleError(schedule, scheduleValid),
        canContinue: _canSchedule(
          state.mode,
          state.amountRial,
          state.months,
          scheduleValid,
        ),
      ),
    );
  }

  void requestStartDate() {
    emit(
      state.copyWith(
        dateDraftInput: state.startDateInput,
        dateDraft: state.startDate,
        isDateDraftError: false,
        canConfirmDate: state.startDate != null,
        effect: ContinuousEffect.date,
      ),
    );
  }

  void updateDateDraft(String input) {
    final value = normalizeBankInputDigits(input);
    final date = JalaliDateParser.parse(value);
    final valid =
        date != null &&
        !date.isBefore(continuousBankDate(state.catalog!.bankTime));
    emit(
      state.copyWith(
        dateDraftInput: value,
        dateDraft: valid ? date : null,
        isDateDraftError: value.isNotEmpty && !valid,
        canConfirmDate: valid,
      ),
    );
  }

  void applyStartDate() {
    final schedule = continuousSchedule(
      date: state.dateDraft!,
      minutes: state.startMinutes,
      interval: state.intervalDays,
      count: state.count,
    );
    final scheduleValid = continuousScheduleValid(
      schedule,
      state.catalog!.bankTime,
    );
    emit(
      state.copyWith(
        startDateInput: state.dateDraftInput,
        startDate: state.dateDraft!,
        schedule: schedule,
        isScheduleValid: scheduleValid,
        isScheduleError: _hasScheduleError(schedule, scheduleValid),
        canContinue: _canSchedule(
          state.mode,
          state.amountRial,
          state.months,
          scheduleValid,
        ),
        effect: ContinuousEffect.closePicker,
      ),
    );
  }

  void requestStartTime() {
    emit(
      state.copyWith(
        timeDraftInput: state.startTimeInput,
        timeDraftMinutes: state.startMinutes,
        isTimeDraftError: false,
        canConfirmTime: state.startMinutes != null,
        effect: ContinuousEffect.time,
      ),
    );
  }

  void updateTimeDraft(String input) {
    final value = normalizeBankInputDigits(input);
    final minutes = continuousTimeMinutes(value);
    emit(
      state.copyWith(
        timeDraftInput: value,
        timeDraftMinutes: minutes,
        isTimeDraftError: value.isNotEmpty && minutes == null,
        canConfirmTime: minutes != null,
      ),
    );
  }

  void applyStartTime() {
    final schedule = continuousSchedule(
      date: state.startDate,
      minutes: state.timeDraftMinutes!,
      interval: state.intervalDays,
      count: state.count,
    );
    final scheduleValid = continuousScheduleValid(
      schedule,
      state.catalog!.bankTime,
    );
    emit(
      state.copyWith(
        startTimeInput: state.timeDraftInput,
        startMinutes: state.timeDraftMinutes!,
        schedule: schedule,
        isScheduleValid: scheduleValid,
        isScheduleError: _hasScheduleError(schedule, scheduleValid),
        canContinue: _canSchedule(
          state.mode,
          state.amountRial,
          state.months,
          scheduleValid,
        ),
        effect: ContinuousEffect.closePicker,
      ),
    );
  }

  void updateSmsEnabled(bool value) {
    emit(state.copyWith(smsEnabled: value));
  }

  void updateDescription(String value) {
    emit(state.copyWith(description: value));
  }

  void updateTermsAcceptance(bool value) {
    emit(state.copyWith(termsAccepted: value, canSubmit: value));
  }

  ContinuousSupportRequest _request(String key) {
    final specified = state.mode == SupporterTransferMode.amount;
    return ContinuousSupportRequest(
      source: state.source!,
      recipient: state.recipient!,
      transfer: ContinuousTransfer(
        mode: state.mode,
        amountRial: specified ? state.amountRial! : null,
        months: specified ? state.months! : null,
      ),
      schedule: state.schedule!,
      smsEnabled: state.smsEnabled,
      description: state.description.trim(),
      consentVersion: state.catalog!.consentVersion,
      idempotencyKey: key,
      inquiry: state.recipientKind == ContinuousRecipientKind.ordinary
          ? state.inquiry!
          : null,
    );
  }

  Future<void> submitRequest() async {
    var request = _request(
      state.submission?.idempotencyKey ?? createRequestIdempotencyKey(),
    );
    if (state.submission != null && request != state.submission) {
      request = _request(createRequestIdempotencyKey());
    }
    emit(
      state.copyWith(
        submissionStatus: RequestStatus.loading,
        submission: request,
      ),
    );
    final result = await submitContinuousSupportUseCase(request);
    switch (result) {
      case Err(:final failure):
        if (failure.code == 'continuous.inquiry.expired') {
          emit(
            state.copyWith(
              submissionStatus: RequestStatus.failure,
              failure: failure,
              message: getRequestErrorMessage(failure),
              step: ContinuousStep.identity,
              stepNumber: 1,
              inquiry: null,
              recipient: null,
              canContinue: false,
            ),
          );
        } else {
          emit(
            state.copyWith(
              submissionStatus: RequestStatus.failure,
              failure: failure,
              message: getRequestErrorMessage(failure),
            ),
          );
        }
      case Success(:final data):
        emit(
          state.copyWith(
            submissionStatus: RequestStatus.success,
            receipt: data,
            canSubmit: false,
            effect: ContinuousEffect.receipt,
          ),
        );
    }
  }

  void requestTerms() {
    emit(
      state.copyWith(
        effect: state.catalog!.terms == null
            ? ContinuousEffect.termsUnavailable
            : ContinuousEffect.terms,
      ),
    );
  }

  void requestCopyTracking() {
    emit(state.copyWith(effect: ContinuousEffect.copyTracking));
  }

  void requestUnavailable() {
    emit(state.copyWith(effect: ContinuousEffect.unavailable));
  }

  void requestBack() {
    switch (state.step) {
      case ContinuousStep.identity:
        emit(
          state.copyWith(
            effect:
                state.source != null ||
                    state.recipientDeposit.isNotEmpty ||
                    state.nationalId.isNotEmpty
                ? ContinuousEffect.confirmExit
                : ContinuousEffect.back,
          ),
        );
      case ContinuousStep.schedule:
        emit(
          state.copyWith(
            step: ContinuousStep.identity,
            stepNumber: 1,
            canContinue: _canIdentity(state.source, state.recipient),
          ),
        );
      case ContinuousStep.review:
        emit(
          state.copyWith(
            step: ContinuousStep.schedule,
            stepNumber: 2,
            canContinue: _canSchedule(
              state.mode,
              state.amountRial,
              state.months,
              state.isScheduleValid,
            ),
          ),
        );
    }
  }

  void applyExitConfirmation(bool? confirmed) {
    if (confirmed == true) {
      emit(state.copyWith(effect: ContinuousEffect.back));
    }
  }

  void applyReceiptResult(ContinuousReceiptAction? result) {
    emit(
      state.copyWith(
        effect: result == ContinuousReceiptAction.reports
            ? ContinuousEffect.reports
            : ContinuousEffect.back,
      ),
    );
  }

  void consumeInteraction() {
    emit(state.copyWith(effect: null));
  }
}
