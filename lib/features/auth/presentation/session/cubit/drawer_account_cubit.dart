import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:pishkhan_mobile/core/di/injection_container.dart';
import 'package:pishkhan_mobile/core/enums/request_status.dart';
import 'package:pishkhan_mobile/core/result/failure.dart';
import 'package:pishkhan_mobile/core/result/result.dart';
import 'package:pishkhan_mobile/core/presentation/mappers/request_error_message_mapper.dart';

import '../../../domain/entities/session_account.dart';
import '../../../domain/usecases/session_usecase.dart';

part 'drawer_account_state.dart';
part 'drawer_account_cubit.freezed.dart';

class DrawerAccountCubit extends Cubit<DrawerAccountState> {
  DrawerAccountCubit() : super(const DrawerAccountState.initial());
  final fetchSessionAccountUseCase = getIt<FetchSessionAccountUseCase>();
  final signOutUseCase = getIt<SignOutUseCase>();

  Future<void> fetchAccount() async {
    emit(state.copyWith(accountStatus: RequestStatus.loading));
    final result = await fetchSessionAccountUseCase();
    switch (result) {
      case Success(:final data):
        emit(
          state.copyWith(accountStatus: RequestStatus.success, account: data),
        );
      case Err(:final failure):
        emit(
          state.copyWith(
            accountStatus: RequestStatus.failure,
            failure: failure,
            message: getRequestErrorMessage(failure),
          ),
        );
    }
  }

  void requestSignOut() {
    emit(state.copyWith(effect: DrawerAccountEffect.confirmSignOut));
  }

  void consumeConfirmation() {
    emit(state.copyWith(effect: null));
  }

  Future<void> signOut() async {
    emit(state.copyWith(signOutStatus: RequestStatus.loading));
    final result = await signOutUseCase();
    switch (result) {
      case Success():
        emit(
          state.copyWith(
            signOutStatus: RequestStatus.success,
            canSignOut: false,
          ),
        );
      case Err(:final failure):
        emit(
          state.copyWith(
            signOutStatus: RequestStatus.failure,
            failure: failure,
            message: getRequestErrorMessage(failure),
          ),
        );
    }
  }
}
