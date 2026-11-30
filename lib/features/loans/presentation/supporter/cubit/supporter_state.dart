part of 'supporter_cubit.dart';

enum SupporterStep { source, recipients, review }

enum SupporterEditorStep { identity, allocation }

enum SupporterEffect {
  manual,
  closeEditor,
  deleteRecipient,
  csvUpload,
  pickCsv,
  closeCsv,
  csvLimit,
  saveTemplate,
  details,
  receipt,
  copyTracking,
  terms,
  termsUnavailable,
  help,
  unavailable,
  confirmExit,
  back,
  home,
  reports,
}

enum SupporterCsvResult { added, overLimit }

enum SupporterReceiptAction { back, reports }

enum SupporterDepositIssue { none, format, sameSource, duplicate }

@Freezed(toStringOverride: false)
abstract class SupporterState with _$SupporterState {
  const factory SupporterState.initial({
    @Default(RequestStatus.initial) RequestStatus catalogStatus,
    @Default(RequestStatus.initial) RequestStatus inquiryStatus,
    @Default(RequestStatus.initial) RequestStatus csvReadStatus,
    @Default(RequestStatus.initial) RequestStatus importStatus,
    @Default(RequestStatus.initial) RequestStatus templateStatus,
    @Default(RequestStatus.initial) RequestStatus submissionStatus,
    SupporterCatalog? catalog,
    CreditDeposit? source,
    @Default(SupporterStep.source) SupporterStep step,
    @Default(<SupporterRecipient>[]) List<SupporterRecipient> recipients,
    @Default(<SupporterPeriodTotal>[]) List<SupporterPeriodTotal> periodTotals,
    @Default(0) int totalRial,
    @Default(0) int remainingRial,
    @Default(false) bool canContinue,
    @Default(false) bool canAddRecipient,
    @Default('') String description,
    @Default(false) bool termsAccepted,
    @Default(false) bool canSubmit,
    @Default(SupporterEditorStep.identity) SupporterEditorStep editorStep,
    SupporterRecipient? editingRecipient,
    SupporterRecipient? deletingRecipient,
    @Default(false) bool deleteFromEditor,
    @Default('') String recipientDeposit,
    @Default('') String recipientNationalId,
    @Default(false) bool isDepositValid,
    @Default(false) bool isDepositError,
    @Default(SupporterDepositIssue.none) SupporterDepositIssue depositIssue,
    @Default(false) bool isNationalIdValid,
    @Default(false) bool isNationalIdError,
    @Default(false) bool canInquire,
    SupporterIdentity? verifiedIdentity,
    @Default(SupporterTransferMode.amount) SupporterTransferMode transferMode,
    @Default(0) int editorAvailableRial,
    @Default(0) int editorAmountRial,
    @Default(0.0) double editorAmountPosition,
    @Default(0.0) double editorMillionTomans,
    @Default(10) int editorMonths,
    @Default(0.0) double editorMonthsPosition,
    String? csvName,
    @Default(0) int csvSizeBytes,
    Uint8List? csvBytes,
    @Default(0.0) double csvProgress,
    // Genuine file-read identity: clearing/replacing a file invalidates late
    // platform callbacks. This is not a navigation/effect sequence counter.
    @Default(0) int csvReadRequestId,
    @Default(false) bool canReviewCsv,
    SupporterCsvResult? csvResult,
    SupporterRequest? request,
    SupporterReceipt? receipt,
    Failure? failure,
    String? message,
    SupporterEffect? effect,
  }) = _SupporterState;
}
