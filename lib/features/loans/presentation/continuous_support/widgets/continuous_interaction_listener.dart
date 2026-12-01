import 'package:avp_ui/avp_ui.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:pishkhan_mobile/core/router/app_routes.dart';
import 'package:pishkhan_mobile/core/router/navigation_actions.dart';
import 'package:pishkhan_mobile/generated/l10n.dart';
import 'package:pishkhan_mobile/shared/widgets/app_service_sheet.dart';
import 'package:pishkhan_mobile/shared/widgets/flow_exit_sheet.dart';

import '../../request/widgets/loan_information_sheet.dart';
import '../../shared/widgets/loan_service_result_sheet.dart';
import '../cubit/continuous_support_cubit.dart';
import 'continuous_date_sheet.dart';
import 'continuous_time_sheet.dart';

class ContinuousInteractionListener
    extends BlocListener<ContinuousSupportCubit, ContinuousSupportState> {
  const ContinuousInteractionListener({super.key, super.child})
    : super(listenWhen: _hasEffect, listener: _execute);
  static bool _hasEffect(
    ContinuousSupportState previous,
    ContinuousSupportState current,
  ) => previous.effect != current.effect && current.effect != null;
  static Future<void> _execute(
    BuildContext context,
    ContinuousSupportState state,
  ) async {
    final cubit = context.read<ContinuousSupportCubit>();
    if (state.effect != ContinuousEffect.back) {
      cubit.consumeInteraction();
    }
    switch (state.effect!) {
      case ContinuousEffect.date:
        await showAppServiceSheet<void>(
          context,
          BlocProvider.value(value: cubit, child: const ContinuousDateSheet()),
        );
      case ContinuousEffect.time:
        await showAppServiceSheet<void>(
          context,
          BlocProvider.value(value: cubit, child: const ContinuousTimeSheet()),
        );
      case ContinuousEffect.closePicker:
        Navigator.of(context, rootNavigator: true).pop();
      case ContinuousEffect.confirmExit:
        final result = await showFlowExitSheet(context);
        if (context.mounted) {
          cubit.applyExitConfirmation(result);
        }
      case ContinuousEffect.receipt:
        final result = await showAppServiceSheet<ContinuousReceiptAction>(
          context,
          LoanServiceResultSheet(
            title: S.current.guaranteeSuccess,
            body: S.current.continuousReceipt,
            trackingId: state.receipt!.trackingId,
            primaryLabel: S.current.depositCreditReports,
            onCopy: cubit.requestCopyTracking,
            backFlex: 137,
            primaryFlex: 186,
            onPrimary: () => Navigator.of(
              context,
              rootNavigator: true,
            ).pop(ContinuousReceiptAction.reports),
            onBack: () => Navigator.of(
              context,
              rootNavigator: true,
            ).pop(ContinuousReceiptAction.back),
          ),
        );
        if (context.mounted) {
          cubit.applyReceiptResult(result);
        }
      case ContinuousEffect.copyTracking:
        await Clipboard.setData(ClipboardData(text: state.receipt!.trackingId));
      case ContinuousEffect.terms:
        await showAppServiceSheet<void>(
          context,
          LoanInformationSheet(
            title: S.current.loanDeferralTerms,
            body: state.catalog!.terms!,
          ),
        );
      case ContinuousEffect.termsUnavailable:
        avpSnackBar(
          context: context,
          type: AvpSnackBarType.error,
          message: S.current.issuanceTermsUnavailable,
        );
      case ContinuousEffect.unavailable:
        avpSnackBar(
          context: context,
          type: AvpSnackBarType.error,
          message: S.current.loanRequestUnavailable,
        );
      case ContinuousEffect.back:
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (context.mounted) {
            NavigationActions.back(context);
          }
        });
      case ContinuousEffect.reports:
        context.go(AppRoutes.requestReports);
    }
  }
}
