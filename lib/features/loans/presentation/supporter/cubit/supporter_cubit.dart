import 'dart:math';
import 'dart:typed_data';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:pishkhan_mobile/core/di/injection_container.dart';
import 'package:pishkhan_mobile/core/enums/request_status.dart';
import 'package:pishkhan_mobile/core/platform/selected_document.dart';
import 'package:pishkhan_mobile/core/presentation/mappers/request_error_message_mapper.dart';
import 'package:pishkhan_mobile/core/result/failure.dart';
import 'package:pishkhan_mobile/core/result/result.dart';
import 'package:pishkhan_mobile/core/validators/national_code_validator.dart';

import '../../../domain/entities/deposit_credit.dart';
import '../../../domain/entities/supporter.dart';
import '../../../domain/entities/supporter_csv.dart';
import '../../../domain/usecases/supporter_usecase.dart';

part 'supporter_state.dart';
part 'supporter_cubit.freezed.dart';

class SupporterCubit extends Cubit<SupporterState> {
  SupporterCubit({
    SupporterState initialState = const SupporterState.initial(),
    this.initialDepositNumber,
  }) : super(initialState);
  final String? initialDepositNumber;
  final fetchSupporterCatalogUseCase = getIt<FetchSupporterCatalogUseCase>();
  final inquireSupporterRecipientUseCase =
      getIt<InquireSupporterRecipientUseCase>();
  final importSupporterCsvUseCase = getIt<ImportSupporterCsvUseCase>();
  final submitSupporterUseCase = getIt<SubmitSupporterUseCase>();

  Future<void> fetchDeposits() async {
    emit(state.copyWith(catalogStatus: RequestStatus.loading));
    final result = await fetchSupporterCatalogUseCase();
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
        final source = data.deposits
            .where((item) => item.number == initialDepositNumber)
            .firstOrNull;
        emit(
          state.copyWith(
            catalogStatus: RequestStatus.success,
            catalog: data,
            source: source,
            remainingRial: source?.creditRial ?? 0,
            canContinue: source != null,
            canAddRecipient:
                source != null && source.creditRial >= data.minimumRial,
          ),
        );
    }
  }

  void selectSource(CreditDeposit deposit) {
    final recipients = deposit == state.source
        ? state.recipients
        : <SupporterRecipient>[];
    final total = totalSupporterCredit(recipients);
    emit(
      state.copyWith(
        source: deposit,
        recipients: recipients,
        periodTotals: supporterPeriodTotals(recipients),
        totalRial: total,
        remainingRial: deposit.creditRial - total,
        canContinue: true,
        canAddRecipient: _canAdd(deposit.creditRial - total),
      ),
    );
  }

  bool _canAdd(int remaining) => remaining >= state.catalog!.minimumRial;
  bool _canContinueRecipients(List<SupporterRecipient> recipients) =>
      recipients.isNotEmpty;
  void continueStep() {
    switch (state.step) {
      case SupporterStep.source:
        emit(
          state.copyWith(
            step: SupporterStep.recipients,
            canContinue: _canContinueRecipients(state.recipients),
          ),
        );
      case SupporterStep.recipients:
        emit(state.copyWith(step: SupporterStep.review));
      case SupporterStep.review:
        break;
    }
  }

  void requestManualRecipient() {
    emit(
      state.copyWith(
        editorStep: SupporterEditorStep.identity,
        editingRecipient: null,
        recipientDeposit: '',
        recipientNationalId: '',
        isDepositValid: false,
        isDepositError: false,
        depositIssue: SupporterDepositIssue.none,
        isNationalIdValid: false,
        isNationalIdError: false,
        canInquire: false,
        effect: SupporterEffect.manual,
      ),
    );
  }

  void updateRecipientDeposit(String value) {
    final normalized = normalizeSupporterDigits(value);
    final issue = _depositIssue(normalized);
    final valid = issue == SupporterDepositIssue.none;
    emit(
      state.copyWith(
        recipientDeposit: normalized,
        depositIssue: issue,
        isDepositValid: valid,
        isDepositError: normalized.isNotEmpty && !valid,
        canInquire: _canInquire(valid, state.isNationalIdValid),
      ),
    );
  }

  SupporterDepositIssue _depositIssue(String deposit) {
    if (!isSupporterDepositValid(deposit)) {
      return SupporterDepositIssue.format;
    }
    if (deposit == state.source!.number) {
      return SupporterDepositIssue.sameSource;
    }
    if (state.recipients.any(
      (item) => item.identity.depositNumber == deposit,
    )) {
      return SupporterDepositIssue.duplicate;
    }
    return SupporterDepositIssue.none;
  }

  bool _canInquire(bool depositValid, bool nationalIdValid) =>
      depositValid && nationalIdValid;
  void updateRecipientNationalId(String value) {
    final normalized = normalizeSupporterDigits(value);
    final valid = NationalCodeValidator.isValid(normalized);
    emit(
      state.copyWith(
        recipientNationalId: normalized,
        isNationalIdValid: valid,
        isNationalIdError: normalized.isNotEmpty && !valid,
        canInquire: _canInquire(state.isDepositValid, valid),
      ),
    );
  }

  Future<void> inquireRecipient() async {
    emit(state.copyWith(inquiryStatus: RequestStatus.loading));
    final result = await inquireSupporterRecipientUseCase(
      SupporterIdentityInput(
        depositNumber: state.recipientDeposit,
        nationalId: state.recipientNationalId,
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
        final amount = min(1000000000, state.remainingRial);
        emit(
          state.copyWith(
            inquiryStatus: RequestStatus.success,
            verifiedIdentity: data,
            editorStep: SupporterEditorStep.allocation,
            transferMode: SupporterTransferMode.amount,
            editorAvailableRial: state.remainingRial,
            editorAmountRial: amount,
            editorAmountPosition: supporterAmountPosition(
              amount,
              state.remainingRial,
              state.catalog!,
            ),
            editorMillionTomans: amount / 10000000,
            editorMonths: 10,
            editorMonthsPosition: supporterMonthsPosition(10, state.catalog!),
          ),
        );
    }
  }

  void requestEditRecipient(SupporterRecipient recipient) {
    final available = state.remainingRial + recipient.amountRial;
    final amount = recipient.mode == SupporterTransferMode.all
        ? available
        : recipient.amountRial;
    emit(
      state.copyWith(
        editingRecipient: recipient,
        verifiedIdentity: recipient.identity,
        editorStep: SupporterEditorStep.allocation,
        transferMode: recipient.mode,
        editorAvailableRial: available,
        editorAmountRial: amount,
        editorAmountPosition: supporterAmountPosition(
          amount,
          available,
          state.catalog!,
        ),
        editorMillionTomans: amount / 10000000,
        editorMonths: recipient.months,
        editorMonthsPosition: supporterMonthsPosition(
          recipient.months,
          state.catalog!,
        ),
        effect: SupporterEffect.manual,
      ),
    );
  }

  void selectTransferMode(SupporterTransferMode mode) {
    final amount = mode == SupporterTransferMode.all
        ? state.editorAvailableRial
        : min(1000000000, state.editorAvailableRial);
    emit(
      state.copyWith(
        transferMode: mode,
        editorAmountRial: amount,
        editorMillionTomans: amount / 10000000,
        editorAmountPosition: supporterAmountPosition(
          amount,
          state.editorAvailableRial,
          state.catalog!,
        ),
        editorMonths: 10,
        editorMonthsPosition: supporterMonthsPosition(10, state.catalog!),
      ),
    );
  }

  void updateAmount(double position) {
    final amount = calculateSupporterAmount(
      position,
      state.editorAvailableRial,
      state.catalog!,
    );
    emit(
      state.copyWith(
        editorAmountRial: amount,
        editorMillionTomans: amount / 10000000,
        editorAmountPosition: supporterAmountPosition(
          amount,
          state.editorAvailableRial,
          state.catalog!,
        ),
      ),
    );
  }

  void updateMonths(double position) {
    final months = calculateSupporterMonths(position, state.catalog!);
    emit(
      state.copyWith(
        editorMonths: months,
        editorMonthsPosition: supporterMonthsPosition(months, state.catalog!),
      ),
    );
  }

  void commitRecipient() {
    final recipient = SupporterRecipient(
      identity: state.verifiedIdentity!,
      amountRial: state.editorAmountRial,
      months: state.editorMonths,
      mode: state.transferMode,
    );
    final recipients = state.editingRecipient == null
        ? [...state.recipients, recipient]
        : [
            for (final item in state.recipients)
              item == state.editingRecipient ? recipient : item,
          ];
    final total = totalSupporterCredit(recipients);
    emit(
      state.copyWith(
        recipients: recipients,
        periodTotals: supporterPeriodTotals(recipients),
        totalRial: total,
        remainingRial: state.source!.creditRial - total,
        canContinue: _canContinueRecipients(recipients),
        canAddRecipient: _canAdd(state.source!.creditRial - total),
      ),
    );
    requestCloseEditor();
  }

  void requestDeleteRecipient(SupporterRecipient recipient) {
    emit(
      state.copyWith(
        deletingRecipient: recipient,
        deleteFromEditor: false,
        effect: SupporterEffect.deleteRecipient,
      ),
    );
  }

  void requestDeleteEditedRecipient() {
    emit(
      state.copyWith(
        deletingRecipient: state.editingRecipient!,
        deleteFromEditor: true,
        effect: SupporterEffect.deleteRecipient,
      ),
    );
  }

  void applyDeleteConfirmation(bool? confirmed) {
    if (confirmed == true) {
      final recipients = state.recipients
          .where((item) => item != state.deletingRecipient)
          .toList();
      final total = totalSupporterCredit(recipients);
      emit(
        state.copyWith(
          recipients: recipients,
          periodTotals: supporterPeriodTotals(recipients),
          totalRial: total,
          remainingRial: state.source!.creditRial - total,
          canContinue: _canContinueRecipients(recipients),
          canAddRecipient: _canAdd(state.source!.creditRial - total),
        ),
      );
      if (state.deleteFromEditor) {
        requestCloseEditor();
      }
    }
  }

  void requestCloseEditor() {
    emit(state.copyWith(effect: SupporterEffect.closeEditor));
  }

  void requestCsvUpload() {
    emit(state.copyWith(effect: SupporterEffect.csvUpload));
  }

  void requestCsvPicker() {
    emit(
      state.copyWith(
        csvReadStatus: RequestStatus.loading,
        csvReadRequestId: state.csvReadRequestId + 1,
        effect: SupporterEffect.pickCsv,
      ),
    );
  }

  bool _isCurrentCsvRead(int requestId) => requestId == state.csvReadRequestId;

  void applyCsvProgress({
    required String name,
    required int size,
    required int read,
    required int requestId,
  }) {
    if (!_isCurrentCsvRead(requestId)) {
      return;
    }
    emit(
      state.copyWith(
        csvName: name,
        csvSizeBytes: size,
        csvBytes: null,
        csvProgress: size > 0 ? (read / size).clamp(0, 1) : 0,
        canReviewCsv: false,
      ),
    );
  }

  void applyCsvSelection(SelectedDocument? file, int requestId) {
    if (!_isCurrentCsvRead(requestId)) {
      return;
    }
    if (file == null) {
      emit(
        state.copyWith(
          csvReadStatus: state.csvBytes == null
              ? RequestStatus.initial
              : RequestStatus.success,
        ),
      );
    } else if (file.bytes.isEmpty ||
        file.bytes.length > supporterCsvMaximumBytes ||
        !file.name.toLowerCase().endsWith('.csv')) {
      const failure = DataFailure('supporter.csv.invalid');
      emit(
        state.copyWith(
          csvReadStatus: RequestStatus.failure,
          failure: failure,
          message: getRequestErrorMessage(failure),
        ),
      );
    } else {
      emit(
        state.copyWith(
          csvReadStatus: RequestStatus.success,
          csvName: file.name,
          csvSizeBytes: file.bytes.length,
          csvBytes: file.bytes,
          csvProgress: 1,
          canReviewCsv: true,
        ),
      );
    }
  }

  void applyCsvPickerFailure(int requestId) {
    if (!_isCurrentCsvRead(requestId)) {
      return;
    }
    const failure = DataFailure('supporter.csv.unavailable');
    emit(
      state.copyWith(
        csvReadStatus: RequestStatus.failure,
        failure: failure,
        message: getRequestErrorMessage(failure),
      ),
    );
  }

  void clearCsv() {
    emit(
      state.copyWith(
        csvReadRequestId: state.csvReadRequestId + 1,
        csvReadStatus: RequestStatus.initial,
        csvName: null,
        csvBytes: null,
        csvSizeBytes: 0,
        csvProgress: 0,
        canReviewCsv: false,
      ),
    );
  }

  Future<void> reviewCsv() async {
    emit(state.copyWith(importStatus: RequestStatus.loading));
    final result = await importSupporterCsvUseCase(
      name: state.csvName!,
      bytes: state.csvBytes!,
      catalog: state.catalog!,
      sourceNumber: state.source!.number,
      existing: state.recipients,
      availableRial: state.remainingRial,
    );
    switch (result) {
      case Err(:final failure):
        emit(
          state.copyWith(
            importStatus: RequestStatus.failure,
            failure: failure,
            message: getRequestErrorMessage(failure),
          ),
        );
      case Success(data: SupporterImportOverLimit()):
        emit(
          state.copyWith(
            importStatus: RequestStatus.success,
            csvResult: SupporterCsvResult.overLimit,
            canReviewCsv: false,
            effect: SupporterEffect.closeCsv,
          ),
        );
      case Success(data: SupporterImported(:final recipients)):
        final combined = [...state.recipients, ...recipients];
        final total = totalSupporterCredit(combined);
        emit(
          state.copyWith(
            importStatus: RequestStatus.success,
            recipients: combined,
            periodTotals: supporterPeriodTotals(combined),
            totalRial: total,
            remainingRial: state.source!.creditRial - total,
            canContinue: _canContinueRecipients(combined),
            canAddRecipient: _canAdd(state.source!.creditRial - total),
            csvResult: SupporterCsvResult.added,
            canReviewCsv: false,
            effect: SupporterEffect.closeCsv,
          ),
        );
    }
  }

  void applyCsvResult(SupporterCsvResult? result) {
    if (result == SupporterCsvResult.overLimit) {
      emit(state.copyWith(effect: SupporterEffect.csvLimit));
    }
  }

  void applyCsvLimitResult(bool? retry) {
    if (retry == true) {
      clearCsv();
      requestCsvUpload();
    }
  }

  void requestTemplate() {
    emit(
      state.copyWith(
        templateStatus: RequestStatus.loading,
        effect: SupporterEffect.saveTemplate,
      ),
    );
  }

  void applyTemplateResult(Result<void> result) {
    switch (result) {
      case Err(:final failure):
        emit(
          state.copyWith(
            templateStatus: RequestStatus.failure,
            failure: failure,
            message: getRequestErrorMessage(failure),
          ),
        );
      case Success():
        emit(state.copyWith(templateStatus: RequestStatus.success));
    }
  }

  void updateDescription(String value) {
    emit(state.copyWith(description: value));
  }

  void updateTermsAcceptance(bool accepted) {
    emit(state.copyWith(termsAccepted: accepted, canSubmit: accepted));
  }

  SupporterRequest _createRequest(String? key) {
    final recipients = state.recipients.toList()
      ..sort(
        (a, b) => a.identity.depositNumber.compareTo(b.identity.depositNumber),
      );
    return SupporterRequest(
      source: state.source!,
      recipients: recipients,
      description: state.description.trim(),
      consentVersion: state.catalog!.consentVersion,
      idempotencyKey:
          key ??
          List.generate(
            16,
            (_) =>
                Random.secure().nextInt(256).toRadixString(16).padLeft(2, '0'),
          ).join(),
    );
  }

  Future<void> submitRequest() async {
    var request = _createRequest(state.request?.idempotencyKey);
    if (state.request != null && request != state.request) {
      request = _createRequest(null);
    }
    emit(
      state.copyWith(submissionStatus: RequestStatus.loading, request: request),
    );
    final result = await submitSupporterUseCase(request);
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
            effect: SupporterEffect.receipt,
          ),
        );
    }
  }

  void requestDetails() {
    emit(state.copyWith(effect: SupporterEffect.details));
  }

  void requestCopyTracking() {
    emit(state.copyWith(effect: SupporterEffect.copyTracking));
  }

  void requestTerms() {
    emit(
      state.copyWith(
        effect: state.catalog?.terms == null
            ? SupporterEffect.termsUnavailable
            : SupporterEffect.terms,
      ),
    );
  }

  void requestHelp() {
    emit(state.copyWith(effect: SupporterEffect.help));
  }

  void requestUnavailable() {
    emit(state.copyWith(effect: SupporterEffect.unavailable));
  }

  void applyReceiptResult(SupporterReceiptAction? result) {
    emit(
      state.copyWith(
        effect: result == SupporterReceiptAction.reports
            ? SupporterEffect.reports
            : SupporterEffect.home,
      ),
    );
  }

  void requestBack() {
    switch (state.step) {
      case SupporterStep.review:
        emit(state.copyWith(step: SupporterStep.recipients));
      case SupporterStep.recipients:
        emit(state.copyWith(step: SupporterStep.source, canContinue: true));
      case SupporterStep.source:
        emit(
          state.copyWith(
            effect: state.source == null
                ? SupporterEffect.back
                : SupporterEffect.confirmExit,
          ),
        );
    }
  }

  void applyExitConfirmation(bool? confirmed) {
    if (confirmed == true) {
      emit(state.copyWith(effect: SupporterEffect.back));
    }
  }

  void consumeInteraction() {
    emit(state.copyWith(effect: null));
  }
}
