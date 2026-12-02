part of 'drawer_account_cubit.dart';

enum DrawerAccountEffect { confirmSignOut }

@Freezed(toStringOverride: false)
abstract class DrawerAccountState with _$DrawerAccountState {
  const factory DrawerAccountState.initial({
    @Default(RequestStatus.initial) RequestStatus accountStatus,
    @Default(RequestStatus.initial) RequestStatus signOutStatus,
    SessionAccount? account,
    DrawerAccountEffect? effect,
    @Default(true) bool canSignOut,
    Failure? failure,
    String? message,
  }) = _DrawerAccountState;
}
