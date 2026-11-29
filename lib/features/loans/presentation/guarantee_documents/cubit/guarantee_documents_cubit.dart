import 'dart:math';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:pishkhan_mobile/core/di/injection_container.dart';
import 'package:pishkhan_mobile/core/enums/request_status.dart';
import 'package:pishkhan_mobile/core/presentation/mappers/request_error_message_mapper.dart';
import 'package:pishkhan_mobile/core/result/failure.dart';
import 'package:pishkhan_mobile/core/result/result.dart';

import '../../../domain/entities/guarantee_document.dart';
import '../../../domain/usecases/guarantee_documents_usecase.dart';

part 'guarantee_documents_state.dart';
part 'guarantee_documents_cubit.freezed.dart';

class GuaranteeDocumentsCubit extends Cubit<GuaranteeDocumentsState> {
  GuaranteeDocumentsCubit({
    GuaranteeDocumentsState initialState =
        const GuaranteeDocumentsState.initial(),
  }) : super(initialState);
  final fetchGuaranteeDocumentsUseCase =
      getIt<FetchGuaranteeDocumentsUseCase>();
  final inquireGuaranteeDocumentUseCase =
      getIt<InquireGuaranteeDocumentUseCase>();
  final submitGuaranteeReturnUseCase = getIt<SubmitGuaranteeReturnUseCase>();

  Future<void> fetchDocuments() async {
    emit(state.copyWith(catalogStatus: RequestStatus.loading));
    final result = await fetchGuaranteeDocumentsUseCase();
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
            visibleDocuments: _documentsForTab(data, state.tab),
            selectedDocuments: _resolveSelection(data),
            showFooter: _canShowFooter(data, state.tab),
            canSubmit: _canSubmit(_resolveSelection(data), state.termsAccepted),
          ),
        );
    }
  }

  List<GuaranteeDocument> _documentsForTab(
    GuaranteeDocumentCatalog catalog,
    GuaranteeDocumentTab tab,
  ) => switch (tab) {
    GuaranteeDocumentTab.ready => catalog.ready,
    GuaranteeDocumentTab.active => catalog.active,
    GuaranteeDocumentTab.history => catalog.history,
  };
  List<GuaranteeDocument> _resolveSelection(GuaranteeDocumentCatalog catalog) =>
      catalog.ready.where(state.selectedDocuments.contains).toList();
  bool _canShowFooter(
    GuaranteeDocumentCatalog catalog,
    GuaranteeDocumentTab tab,
  ) => tab == GuaranteeDocumentTab.ready && catalog.ready.isNotEmpty;
  bool _canSubmit(List<GuaranteeDocument> documents, bool accepted) =>
      documents.isNotEmpty && accepted;
  bool _canReturn(GuaranteeDocumentInquiry inquiry) =>
      inquiry.document.status == GuaranteeDocumentStatus.returnable;
  bool _canSubmitManual(GuaranteeDocumentInquiry inquiry, bool accepted) =>
      _canReturn(inquiry) && accepted;

  void selectTab(GuaranteeDocumentTab tab) {
    emit(
      state.copyWith(
        tab: tab,
        visibleDocuments: _documentsForTab(state.catalog!, tab),
        showFooter: _canShowFooter(state.catalog!, tab),
      ),
    );
  }

  void toggleDocument(GuaranteeDocument document) {
    final selected = state.selectedDocuments.contains(document)
        ? state.selectedDocuments.where((item) => item != document).toList()
        : [...state.selectedDocuments, document];
    emit(
      state.copyWith(
        selectedDocuments: selected,
        canSubmit: _canSubmit(selected, state.termsAccepted),
      ),
    );
  }

  void updateTermsAcceptance(bool accepted) {
    emit(
      state.copyWith(
        termsAccepted: accepted,
        canSubmit: _canSubmit(state.selectedDocuments, accepted),
      ),
    );
  }

  void requestManualEntry() {
    emit(state.copyWith(effect: GuaranteeDocumentsEffect.manualEntry));
  }

  void selectManualType(GuaranteeDocumentType type) {
    final valid = GuaranteeIdentifierValidator.isValid(type, state.identifier);
    emit(
      state.copyWith(
        manualType: type,
        isIdentifierValid: valid,
        isIdentifierError: false,
        canInquire: valid,
      ),
    );
  }

  void updateIdentifier(String identifier) {
    final valid = GuaranteeIdentifierValidator.isValid(
      state.manualType,
      identifier,
    );
    emit(
      state.copyWith(
        identifier: identifier,
        isIdentifierValid: valid,
        isIdentifierError: false,
        canInquire: valid,
      ),
    );
  }

  void clearIdentifier() {
    updateIdentifier('');
  }

  void validateIdentifier() {
    emit(state.copyWith(isIdentifierError: !state.isIdentifierValid));
  }

  void editManualDocument() {
    emit(state.copyWith(manualStep: GuaranteeManualStep.entry));
  }

  Future<void> inquireDocument() async {
    emit(state.copyWith(inquiryStatus: RequestStatus.loading));
    final result = await inquireGuaranteeDocumentUseCase(
      state.manualType,
      state.identifier,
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
            isManualReturnable: _canReturn(data),
            manualStep: GuaranteeManualStep.review,
            manualTermsAccepted: false,
            canSubmitManual: _canSubmitManual(data, false),
          ),
        );
    }
  }

  void updateManualTermsAcceptance(bool accepted) {
    emit(
      state.copyWith(
        manualTermsAccepted: accepted,
        canSubmitManual: _canSubmitManual(state.inquiry!, accepted),
      ),
    );
  }

  GuaranteeReturnRequest _createRequest(
    List<GuaranteeDocument> documents,
    GuaranteeReturnSource source,
    String? token,
    String? key,
  ) => GuaranteeReturnRequest(
    documents: [...documents]..sort((a, b) => a.id.compareTo(b.id)),
    consentVersion: state.catalog!.consentVersion,
    source: source,
    inquiryToken: token,
    idempotencyKey:
        key ??
        List.generate(
          16,
          (_) => Random.secure().nextInt(256).toRadixString(16).padLeft(2, '0'),
        ).join(),
  );

  Future<void> submitSelectedDocuments() async {
    await _submitReturn(
      _createRequest(
        state.selectedDocuments,
        GuaranteeReturnSource.list,
        null,
        state.request?.idempotencyKey,
      ),
    );
  }

  Future<void> submitManualDocument() async {
    await _submitReturn(
      _createRequest(
        [state.inquiry!.document],
        GuaranteeReturnSource.manual,
        state.inquiry!.token,
        state.request?.idempotencyKey,
      ),
    );
  }

  Future<void> _submitReturn(GuaranteeReturnRequest input) async {
    final request = state.request != null && input != state.request
        ? _createRequest(
            input.documents,
            input.source,
            input.inquiryToken,
            null,
          )
        : input;
    emit(
      state.copyWith(submissionStatus: RequestStatus.loading, request: request),
    );
    final result = await submitGuaranteeReturnUseCase(request);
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
            canSubmitManual: false,
            effect: request.source == GuaranteeReturnSource.manual
                ? GuaranteeDocumentsEffect.manualSubmitted
                : GuaranteeDocumentsEffect.receipt,
          ),
        );
    }
  }

  void applyManualResult(GuaranteeManualResult? result) {
    if (result == GuaranteeManualResult.submitted) {
      emit(state.copyWith(effect: GuaranteeDocumentsEffect.receipt));
    }
  }

  void applyReceiptResult(GuaranteeReceiptAction? action) {
    emit(
      state.copyWith(
        effect: action == GuaranteeReceiptAction.reports
            ? GuaranteeDocumentsEffect.reports
            : GuaranteeDocumentsEffect.home,
      ),
    );
  }

  void requestDetails(GuaranteeDocument document) {
    emit(
      state.copyWith(
        detailsDocument: document,
        effect: GuaranteeDocumentsEffect.details,
      ),
    );
  }

  void requestTerms() {
    emit(
      state.copyWith(
        effect: state.catalog?.terms == null
            ? GuaranteeDocumentsEffect.termsUnavailable
            : GuaranteeDocumentsEffect.terms,
      ),
    );
  }

  void requestHelp() {
    emit(state.copyWith(effect: GuaranteeDocumentsEffect.help));
  }

  void requestUnavailable() {
    emit(state.copyWith(effect: GuaranteeDocumentsEffect.unavailable));
  }

  void requestCopyTracking() {
    emit(state.copyWith(effect: GuaranteeDocumentsEffect.copyTracking));
  }

  void requestBack() {
    emit(
      state.copyWith(
        effect: state.selectedDocuments.isNotEmpty || state.termsAccepted
            ? GuaranteeDocumentsEffect.confirmExit
            : GuaranteeDocumentsEffect.back,
      ),
    );
  }

  void applyExitConfirmation(bool? confirmed) {
    if (confirmed == true) {
      emit(state.copyWith(effect: GuaranteeDocumentsEffect.back));
    }
  }

  void consumeInteraction() {
    emit(state.copyWith(effect: null));
  }
}
