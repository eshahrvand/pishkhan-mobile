part of 'guarantee_documents_cubit.dart';

enum GuaranteeManualStep { entry, review }

enum GuaranteeManualResult { submitted }

enum GuaranteeReceiptAction { back, reports }

enum GuaranteeDocumentsEffect {
  manualEntry,
  manualSubmitted,
  receipt,
  details,
  terms,
  termsUnavailable,
  help,
  unavailable,
  copyTracking,
  confirmExit,
  back,
  home,
  reports,
}

@Freezed(toStringOverride: false)
abstract class GuaranteeDocumentsState with _$GuaranteeDocumentsState {
  const factory GuaranteeDocumentsState.initial({
    @Default(RequestStatus.initial) RequestStatus catalogStatus,
    @Default(RequestStatus.initial) RequestStatus inquiryStatus,
    @Default(RequestStatus.initial) RequestStatus submissionStatus,
    GuaranteeDocumentCatalog? catalog,
    @Default(GuaranteeDocumentTab.ready) GuaranteeDocumentTab tab,
    @Default([]) List<GuaranteeDocument> visibleDocuments,
    @Default([]) List<GuaranteeDocument> selectedDocuments,
    @Default(false) bool termsAccepted,
    @Default(false) bool canSubmit,
    @Default(false) bool showFooter,
    @Default(GuaranteeManualStep.entry) GuaranteeManualStep manualStep,
    @Default(GuaranteeDocumentType.electronicCheque)
    GuaranteeDocumentType manualType,
    @Default('') String identifier,
    @Default(false) bool isIdentifierValid,
    @Default(false) bool isIdentifierError,
    @Default(false) bool canInquire,
    GuaranteeDocumentInquiry? inquiry,
    @Default(false) bool isManualReturnable,
    @Default(false) bool manualTermsAccepted,
    @Default(false) bool canSubmitManual,
    GuaranteeReturnRequest? request,
    GuaranteeReturnReceipt? receipt,
    GuaranteeDocument? detailsDocument,
    GuaranteeDocumentsEffect? effect,
    Failure? failure,
    String? message,
  }) = _GuaranteeDocumentsState;
}
