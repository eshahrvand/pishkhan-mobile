import 'dart:math';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:pishkhan_mobile/core/di/injection_container.dart';
import 'package:pishkhan_mobile/core/enums/request_status.dart';
import 'package:pishkhan_mobile/core/presentation/mappers/request_error_message_mapper.dart';
import 'package:pishkhan_mobile/core/result/failure.dart';
import 'package:pishkhan_mobile/core/result/result.dart';

import '../../../domain/entities/deposit_credit.dart';
import '../../../domain/usecases/deposit_credit_usecase.dart';

part 'deposit_credit_state.dart';
part 'deposit_credit_cubit.freezed.dart';

class DepositCreditCubit extends Cubit<DepositCreditState> {
  DepositCreditCubit({
    DepositCreditState initialState = const DepositCreditState.initial(),
  }) : super(initialState);
  final fetchDepositCreditCatalogUseCase =
      getIt<FetchDepositCreditCatalogUseCase>();
  final submitDepositCreditUseCase = getIt<SubmitDepositCreditUseCase>();

  Future<void> fetchDeposits() async {
    emit(state.copyWith(catalogStatus: RequestStatus.loading));
    final result = await fetchDepositCreditCatalogUseCase();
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

  void selectDestination(CreditDeposit deposit) {
    emit(
      state.copyWith(
        destination: deposit,
        sourceDeposits: state.catalog!.deposits
            .where(
              (item) =>
                  item != deposit &&
                  item.creditRial >= state.catalog!.minimumRial,
            )
            .toList(),
        allocations: [],
        totalRial: 0,
        allSourcesSelected: false,
        canContinue: true,
      ),
    );
  }

  void continueStep() {
    switch (state.step) {
      case DepositCreditStep.destination:
        emit(
          state.copyWith(
            step: DepositCreditStep.sources,
            canContinue: _canContinueSources(state.allocations),
          ),
        );
      case DepositCreditStep.sources:
        emit(state.copyWith(step: DepositCreditStep.review));
      case DepositCreditStep.review:
        break;
    }
  }

  void toggleSource(CreditDeposit deposit) {
    final allocations = state.allocations.any((item) => item.deposit == deposit)
        ? state.allocations.where((item) => item.deposit != deposit).toList()
        : [
            ...state.allocations,
            calculateDepositCreditAllocation(deposit, 1, state.catalog!),
          ];
    emit(
      state.copyWith(
        allocations: allocations,
        totalRial: totalDepositCredit(allocations),
        allSourcesSelected: _allSelected(allocations),
        canContinue: _canContinueSources(allocations),
      ),
    );
  }

  bool _allSelected(List<DepositCreditAllocation> allocations) =>
      _canContinueSources(allocations) &&
      allocations.length == state.sourceDeposits.length &&
      allocations.every((item) => item.amountRial == item.deposit.creditRial);

  bool _canContinueSources(List<DepositCreditAllocation> allocations) =>
      allocations.isNotEmpty;

  void toggleAllSources(bool selected) {
    final allocations = selected
        ? [
            for (final deposit in state.sourceDeposits)
              calculateDepositCreditAllocation(deposit, 1, state.catalog!),
          ]
        : <DepositCreditAllocation>[];
    emit(
      state.copyWith(
        allocations: allocations,
        totalRial: totalDepositCredit(allocations),
        allSourcesSelected: _allSelected(allocations),
        canContinue: _canContinueSources(allocations),
      ),
    );
  }

  void updateSourceAmount(CreditDeposit deposit, double position) {
    final allocations = [
      for (final item in state.allocations)
        item.deposit == deposit
            ? calculateDepositCreditAllocation(
                deposit,
                position,
                state.catalog!,
              )
            : item,
    ];
    emit(
      state.copyWith(
        allocations: allocations,
        totalRial: totalDepositCredit(allocations),
        allSourcesSelected: _allSelected(allocations),
      ),
    );
  }

  void updateDescription(String value) {
    emit(state.copyWith(description: value));
  }

  void updateTermsAcceptance(bool accepted) {
    emit(state.copyWith(termsAccepted: accepted, canSubmit: accepted));
  }

  DepositCreditRequest _createRequest(String? key) => DepositCreditRequest(
    destination: state.destination!,
    allocations: [
      for (final deposit in state.sourceDeposits)
        ...state.allocations.where((item) => item.deposit == deposit),
    ],
    description: state.description.trim(),
    consentVersion: state.catalog!.consentVersion,
    idempotencyKey:
        key ??
        List.generate(
          16,
          (_) => Random.secure().nextInt(256).toRadixString(16).padLeft(2, '0'),
        ).join(),
  );

  Future<void> submitRequest() async {
    var request = _createRequest(state.request?.idempotencyKey);
    if (state.request != null && request != state.request) {
      request = _createRequest(null);
    }
    emit(
      state.copyWith(submissionStatus: RequestStatus.loading, request: request),
    );
    final result = await submitDepositCreditUseCase(request);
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
            effect: DepositCreditEffect.receipt,
          ),
        );
    }
  }

  void requestSources() {
    emit(state.copyWith(effect: DepositCreditEffect.sources));
  }

  void requestTerms() {
    emit(
      state.copyWith(
        effect: state.catalog?.terms == null
            ? DepositCreditEffect.termsUnavailable
            : DepositCreditEffect.terms,
      ),
    );
  }

  void requestHelp() {
    emit(state.copyWith(effect: DepositCreditEffect.help));
  }

  void requestUnavailable() {
    emit(state.copyWith(effect: DepositCreditEffect.unavailable));
  }

  void requestCopyTracking() {
    emit(state.copyWith(effect: DepositCreditEffect.copyTracking));
  }

  void applyReceiptResult(DepositCreditReceiptAction? result) {
    emit(
      state.copyWith(
        effect: result == DepositCreditReceiptAction.reports
            ? DepositCreditEffect.reports
            : DepositCreditEffect.home,
      ),
    );
  }

  void requestBack() {
    switch (state.step) {
      case DepositCreditStep.review:
        emit(state.copyWith(step: DepositCreditStep.sources));
      case DepositCreditStep.sources:
        emit(
          state.copyWith(
            step: DepositCreditStep.destination,
            canContinue: true,
          ),
        );
      case DepositCreditStep.destination:
        emit(
          state.copyWith(
            effect: state.destination == null
                ? DepositCreditEffect.back
                : DepositCreditEffect.confirmExit,
          ),
        );
    }
  }

  void applyExitConfirmation(bool? confirmed) {
    if (confirmed == true) {
      emit(state.copyWith(effect: DepositCreditEffect.back));
    }
  }

  void consumeInteraction() {
    emit(state.copyWith(effect: null));
  }
}
