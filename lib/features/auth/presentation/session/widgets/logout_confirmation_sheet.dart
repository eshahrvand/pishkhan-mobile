import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pishkhan_mobile/core/enums/request_status.dart';
import 'package:pishkhan_mobile/generated/l10n.dart';
import 'package:pishkhan_mobile/shared/widgets/app_decision_sheet.dart';

import '../cubit/drawer_account_cubit.dart';

class LogoutConfirmationSheet extends StatelessWidget {
  const LogoutConfirmationSheet({super.key});
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<DrawerAccountCubit, DrawerAccountState>(
      builder: (context, state) {
        return PopScope(
          canPop: state.signOutStatus != RequestStatus.loading,
          child: AppDecisionSheet(
            title: S.current.logoutLabel,
            message: S.current.logoutConfirmation,
            confirmLabel: S.current.logoutConfirmLabel,
            cancelLabel: S.current.backLabel,
            isLoading: state.signOutStatus == RequestStatus.loading,
            isConfirmActive: state.canSignOut,
            isCancelActive: state.signOutStatus != RequestStatus.loading,
            onConfirm: context.read<DrawerAccountCubit>().signOut,
          ),
        );
      },
    );
  }
}
