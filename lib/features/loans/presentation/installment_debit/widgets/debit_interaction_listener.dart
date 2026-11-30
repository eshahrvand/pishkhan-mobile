import 'package:avp_ui/avp_ui.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:pishkhan_mobile/core/router/app_routes.dart';
import 'package:pishkhan_mobile/core/router/navigation_actions.dart';
import 'package:pishkhan_mobile/generated/l10n.dart';
import 'package:pishkhan_mobile/shared/widgets/app_service_sheet.dart';
import 'package:pishkhan_mobile/shared/widgets/app_decision_sheet.dart';
import 'package:pishkhan_mobile/shared/widgets/flow_exit_sheet.dart';

import '../../request/widgets/loan_information_sheet.dart';
import '../../shared/widgets/loan_service_result_sheet.dart';
import '../cubit/installment_debit_cubit.dart';
import 'debit_labels.dart';

class DebitInteractionListener
    extends BlocListener<InstallmentDebitCubit, InstallmentDebitState> {
  const DebitInteractionListener({super.key, super.child})
    : super(listenWhen: _hasEffect, listener: _execute);
  static bool _hasEffect(
    InstallmentDebitState previous,
    InstallmentDebitState current,
  ) => previous.effect != current.effect && current.effect != null;
  static Future<void> _execute(
    BuildContext context,
    InstallmentDebitState state,
  ) async {
    final cubit = context.read<InstallmentDebitCubit>();
    if (state.effect != DebitEffect.back) {
      cubit.consumeInteraction();
    }
    switch (state.effect!) {
      case DebitEffect.deletePayer:
        final result = await showAppServiceSheet<bool>(
          context,
          AppDecisionSheet(
            title: S.current.debitDeleteTitle,
            message: debitDeleteMessage(
              state.deletingPayer!,
              state.selectedLoan!.isMine,
            ),
            confirmLabel: S.current.debitDeleteConfirm,
            cancelLabel: S.current.supporterCancel,
            onConfirm: () =>
                Navigator.of(context, rootNavigator: true).pop(true),
          ),
        );
        if (context.mounted) {
          cubit.applyDeleteConfirmation(result);
        }
      case DebitEffect.discard:
        final result = await showFlowExitSheet(context);
        if (context.mounted) {
          cubit.applyDiscardConfirmation(result);
        }
      case DebitEffect.receipt:
        final result = await showAppServiceSheet<DebitReceiptAction>(
          context,
          LoanServiceResultSheet(
            title: S.current.guaranteeSuccess,
            body: debitReceiptBody(state.receipt!),
            trackingId: state.receipt!.trackingId,
            primaryLabel: S.current.depositCreditReports,
            onCopy: cubit.requestCopyTracking,
            backFlex: 137,
            primaryFlex: 186,
            onPrimary: () => Navigator.of(
              context,
              rootNavigator: true,
            ).pop(DebitReceiptAction.reports),
            onBack: () => Navigator.of(
              context,
              rootNavigator: true,
            ).pop(DebitReceiptAction.back),
          ),
        );
        if (context.mounted) {
          cubit.applyReceiptResult(result);
        }
      case DebitEffect.copyTracking:
        await Clipboard.setData(ClipboardData(text: state.receipt!.trackingId));
      case DebitEffect.terms:
        await showAppServiceSheet<void>(
          context,
          LoanInformationSheet(
            title: S.current.loanDeferralTerms,
            body: state.catalog!.terms!,
          ),
        );
      case DebitEffect.termsUnavailable:
        avpSnackBar(
          context: context,
          type: AvpSnackBarType.error,
          message: S.current.issuanceTermsUnavailable,
        );
      case DebitEffect.invalidMove:
        avpSnackBar(
          context: context,
          type: AvpSnackBarType.error,
          message: S.current.debitInvalidPosition,
        );
      case DebitEffect.unavailable:
        avpSnackBar(
          context: context,
          type: AvpSnackBarType.error,
          message: S.current.loanRequestUnavailable,
        );
      case DebitEffect.back:
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (context.mounted) {
            NavigationActions.back(context);
          }
        });
      case DebitEffect.reports:
        context.go(AppRoutes.requestReports);
    }
  }
}
