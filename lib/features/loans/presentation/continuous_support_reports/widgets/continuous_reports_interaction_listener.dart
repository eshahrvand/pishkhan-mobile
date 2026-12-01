import 'package:avp_ui/avp_ui.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pishkhan_mobile/core/router/navigation_actions.dart';
import 'package:pishkhan_mobile/generated/l10n.dart';
import 'package:pishkhan_mobile/shared/widgets/app_service_sheet.dart';

import '../cubit/continuous_support_reports_cubit.dart';
import 'continuous_plan_details_sheet.dart';
import 'continuous_cancellation_sheet.dart';

class ContinuousReportsInteractionListener
    extends
        BlocListener<
          ContinuousSupportReportsCubit,
          ContinuousSupportReportsState
        > {
  const ContinuousReportsInteractionListener({super.key, super.child})
    : super(listenWhen: _hasEffect, listener: _execute);
  static bool _hasEffect(
    ContinuousSupportReportsState previous,
    ContinuousSupportReportsState current,
  ) => previous.effect != current.effect && current.effect != null;
  static Future<void> _execute(
    BuildContext context,
    ContinuousSupportReportsState state,
  ) async {
    final cubit = context.read<ContinuousSupportReportsCubit>();
    if (state.effect != ContinuousReportsEffect.back) {
      cubit.consumeInteraction();
    }
    switch (state.effect!) {
      case ContinuousReportsEffect.details:
        final result = await showAppServiceSheet<bool>(
          context,
          ContinuousPlanDetailsSheet(plan: state.selectedPlan!),
        );
        if (context.mounted) {
          cubit.applyPlanDetailsResult(result);
        }
      case ContinuousReportsEffect.confirmOccurrence:
        await showAppServiceSheet<void>(
          context,
          BlocProvider.value(
            value: cubit,
            child: const ContinuousOccurrenceCancellationSheet(),
          ),
          isDismissible: false,
        );
      case ContinuousReportsEffect.confirmPlan:
        await showAppServiceSheet<void>(
          context,
          BlocProvider.value(
            value: cubit,
            child: const ContinuousPlanCancellationSheet(),
          ),
          isDismissible: false,
        );
      case ContinuousReportsEffect.closeConfirmation:
        Navigator.of(context, rootNavigator: true).pop();
      case ContinuousReportsEffect.unavailable:
        avpSnackBar(
          context: context,
          type: AvpSnackBarType.error,
          message: S.current.loanRequestUnavailable,
        );
      case ContinuousReportsEffect.back:
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (context.mounted) {
            NavigationActions.back(context);
          }
        });
    }
  }
}
