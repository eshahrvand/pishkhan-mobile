import 'package:avp_ui/avp_ui.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pishkhan_mobile/core/config/constant.dart';
import 'package:pishkhan_mobile/core/enums/request_status.dart';
import 'package:pishkhan_mobile/generated/l10n.dart';
import 'package:pishkhan_mobile/shared/widgets/app_service_sheet.dart';

import '../cubit/drawer_account_cubit.dart';
import 'logout_confirmation_sheet.dart';

/// Pinned outside the navigation list, matching the reference account row.
class DrawerAccountFooter extends StatelessWidget {
  const DrawerAccountFooter({super.key});

  Future<void> _openConfirmation(
    BuildContext context,
    DrawerAccountState state,
  ) async {
    final cubit = context.read<DrawerAccountCubit>();
    cubit.consumeConfirmation();
    await showAppServiceSheet<void>(
      context,
      BlocProvider.value(value: cubit, child: const LogoutConfirmationSheet()),
    );
  }

  void _showFailure(BuildContext context, DrawerAccountState state) {
    avpSnackBar(
      context: context,
      type: AvpSnackBarType.error,
      message: state.message!,
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => DrawerAccountCubit()..fetchAccount(),
      child: MultiBlocListener(
        listeners: [
          BlocListener<DrawerAccountCubit, DrawerAccountState>(
            listenWhen: (previous, current) =>
                previous.effect != current.effect &&
                current.effect == DrawerAccountEffect.confirmSignOut,
            listener: _openConfirmation,
          ),
          BlocListener<DrawerAccountCubit, DrawerAccountState>(
            listenWhen: (previous, current) =>
                previous.signOutStatus != current.signOutStatus &&
                current.signOutStatus == RequestStatus.failure,
            listener: _showFailure,
          ),
          BlocListener<DrawerAccountCubit, DrawerAccountState>(
            listenWhen: (previous, current) =>
                previous.accountStatus != current.accountStatus &&
                current.accountStatus == RequestStatus.failure,
            listener: _showFailure,
          ),
        ],
        child: BlocBuilder<DrawerAccountCubit, DrawerAccountState>(
          builder: (context, state) {
            return SafeArea(
              top: false,
              child: Padding(
                padding: const EdgeInsets.fromLTRB(16, 0, 16, 32),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Divider(
                      height: 1,
                      thickness: 1,
                      color: context.colors.borderSubtle,
                    ),
                    const SizedBox(height: 24),
                    Row(
                      children: [
                        Container(
                          width: 40,
                          height: 40,
                          decoration: BoxDecoration(
                            color: context.colors.surfaceSubtle,
                            shape: BoxShape.circle,
                          ),
                          alignment: Alignment.center,
                          child: const AvpImage(
                            image: '${AppConstants.baseImage}auth_user.svg',
                            width: 20,
                            height: 20,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                state.account?.name.isNotEmpty == true
                                    ? state.account!.name
                                    : S.current.profileLabel,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: Theme.of(context).textTheme.bodyMedium
                                    ?.copyWith(fontWeight: FontWeight.w500),
                              ),
                              const SizedBox(height: 2),
                              if (state.account != null)
                                Text(
                                  state.account!.mobile,
                                  textDirection: TextDirection.ltr,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: Theme.of(context).textTheme.bodySmall
                                      ?.copyWith(
                                        color: context.colors.textSecondary,
                                      ),
                                ),
                            ],
                          ),
                        ),
                        AppButton(
                          size: AppButtonSize.lg,
                          variant: AppButtonVariant.text,
                          icon: const AvpImage(
                            image: '${AppConstants.baseImage}drawer_logout.svg',
                            width: 20,
                            height: 20,
                          ),
                          tooltip: S.current.logoutLabel,
                          semanticLabel: S.current.logoutLabel,
                          onPressed: context
                              .read<DrawerAccountCubit>()
                              .requestSignOut,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
