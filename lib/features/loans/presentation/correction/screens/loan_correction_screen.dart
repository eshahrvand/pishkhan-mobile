import 'package:avp_ui/avp_ui.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:pishkhan_mobile/core/config/constant.dart';
import 'package:pishkhan_mobile/core/enums/request_status.dart';
import 'package:pishkhan_mobile/core/router/app_routes.dart';
import 'package:pishkhan_mobile/core/router/navigation_actions.dart';
import 'package:pishkhan_mobile/generated/l10n.dart';
import 'package:pishkhan_mobile/shared/widgets/app_assistant_button.dart';
import 'package:pishkhan_mobile/shared/widgets/app_service_sheet.dart';
import 'package:pishkhan_mobile/shared/widgets/app_top_bar.dart';
import 'package:pishkhan_mobile/shared/widgets/app_top_bar_action.dart';
import 'package:pishkhan_mobile/shared/widgets/deposit_request_footer.dart';
import 'package:pishkhan_mobile/shared/widgets/flow_exit_sheet.dart';

import '../../request/widgets/loan_information_sheet.dart';
import '../../shared/widgets/loan_details_sheet.dart';
import '../../shared/widgets/loan_service_result_sheet.dart';
import '../cubit/loan_correction_cubit.dart';
import '../widgets/loan_correction_content.dart';

class LoanCorrectionScreen extends StatelessWidget {
  const LoanCorrectionScreen({super.key, this.initialLoanNumber});
  final String? initialLoanNumber;
  void _showFailure(BuildContext context, LoanCorrectionState state) {
    avpSnackBar(
      context: context,
      type: AvpSnackBarType.error,
      message: state.message!,
    );
  }

  Future<void> _handleEffect(
    BuildContext context,
    LoanCorrectionState state,
  ) async {
    final cubit = context.read<LoanCorrectionCubit>();
    if (state.effect != LoanCorrectionEffect.back) cubit.consumeInteraction();
    switch (state.effect!) {
      case LoanCorrectionEffect.details:
        await showAppServiceSheet<void>(
          context,
          LoanDetailsSheet(loan: state.detailsPayment!.loan),
        );
      case LoanCorrectionEffect.terms:
        await showAppServiceSheet<void>(
          context,
          LoanInformationSheet(
            title: S.current.loanDeferralTerms,
            body: state.catalog!.terms!,
          ),
        );
      case LoanCorrectionEffect.termsUnavailable:
        avpSnackBar(
          context: context,
          type: AvpSnackBarType.error,
          message: S.current.issuanceTermsUnavailable,
        );
      case LoanCorrectionEffect.help:
        await showAppServiceSheet<void>(
          context,
          LoanInformationSheet(
            title: S.current.loanCorrectionTitle,
            body:
                '${S.current.loanCorrectionIntro}\n\n${S.current.loanCorrectionCondition}',
          ),
        );
      case LoanCorrectionEffect.unavailable:
        avpSnackBar(
          context: context,
          type: AvpSnackBarType.error,
          message: S.current.loanRequestUnavailable,
        );
      case LoanCorrectionEffect.receipt:
        final result = await showAppServiceSheet<LoanCorrectionResultAction>(
          context,
          LoanServiceResultSheet(
            title: S.current.loanDeferralSuccess,
            body: S.current.loanCorrectionReceipt,
            trackingId: state.receipt!.trackingId,
            onCopy: cubit.requestCopyTracking,
            primaryLabel: S.current.loanDeferralReports,
            onPrimary: () => Navigator.of(
              context,
              rootNavigator: true,
            ).pop(LoanCorrectionResultAction.reports),
            onBack: () => Navigator.of(
              context,
              rootNavigator: true,
            ).pop(LoanCorrectionResultAction.back),
          ),
        );
        if (context.mounted) cubit.applyReceiptResult(result);
      case LoanCorrectionEffect.blocked:
        final result = await showAppServiceSheet<LoanCorrectionResultAction>(
          context,
          LoanServiceResultSheet(
            image: '${AppConstants.baseImage}loan_correction_blocked.svg',
            title: S.current.loanCorrectionBlockedTitle,
            body: S.current.loanCorrectionBlockedBody(
              state.activeRequestNumber!,
            ),
            primaryLabel: S.current.loanCorrectionViewActive,
            backFlex: 89,
            primaryFlex: 234,
            onPrimary: () => Navigator.of(
              context,
              rootNavigator: true,
            ).pop(LoanCorrectionResultAction.activeRequest),
            onBack: () => Navigator.of(
              context,
              rootNavigator: true,
            ).pop(LoanCorrectionResultAction.back),
          ),
        );
        if (context.mounted) cubit.applyBlockedResult(result);
      case LoanCorrectionEffect.copyTracking:
        await Clipboard.setData(ClipboardData(text: state.receipt!.trackingId));
      case LoanCorrectionEffect.confirmExit:
        final result = await showFlowExitSheet(context);
        if (context.mounted) cubit.applyExitConfirmation(result);
      case LoanCorrectionEffect.back:
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (context.mounted) NavigationActions.back(context);
        });
      case LoanCorrectionEffect.home:
        context.go(AppRoutes.home);
      case LoanCorrectionEffect.reports:
        context.go(AppRoutes.requestReports);
      case LoanCorrectionEffect.activeRequest:
        context.go(AppRoutes.loanRequest);
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) =>
          LoanCorrectionCubit(initialLoanNumber: initialLoanNumber)
            ..fetchPayments(),
      child: MultiBlocListener(
        listeners: [
          BlocListener<LoanCorrectionCubit, LoanCorrectionState>(
            listenWhen: (previous, current) =>
                previous.catalogStatus != current.catalogStatus &&
                current.catalogStatus == RequestStatus.failure,
            listener: _showFailure,
          ),
          BlocListener<LoanCorrectionCubit, LoanCorrectionState>(
            listenWhen: (previous, current) =>
                previous.submissionStatus != current.submissionStatus &&
                current.submissionStatus == RequestStatus.failure,
            listener: _showFailure,
          ),
          BlocListener<LoanCorrectionCubit, LoanCorrectionState>(
            listenWhen: (previous, current) =>
                previous.effect != current.effect && current.effect != null,
            listener: _handleEffect,
          ),
        ],
        child: BlocBuilder<LoanCorrectionCubit, LoanCorrectionState>(
          builder: (context, state) {
            final cubit = context.read<LoanCorrectionCubit>();
            return PopScope(
              canPop: state.effect == LoanCorrectionEffect.back,
              onPopInvokedWithResult: (didPop, result) {
                if (!didPop &&
                    state.catalogStatus != RequestStatus.loading &&
                    state.submissionStatus != RequestStatus.loading) {
                  cubit.requestBack();
                }
              },
              child: Scaffold(
                backgroundColor: context.colors.surfaceSubtle,
                body: SafeArea(
                  child: Column(
                    children: [
                      AppTopBar(
                        title: S.current.loanCorrectionTitle,
                        leadingAction: AppTopBarAction(
                          asset:
                              '${AppConstants.baseImage}loan_estimate_help.svg',
                          tooltip: S.current.loanCorrectionTitle,
                          onPressed: cubit.requestHelp,
                          isActive:
                              state.submissionStatus != RequestStatus.loading,
                        ),
                        trailingIcon: const AvpImage(
                          image:
                              '${AppConstants.baseImage}deposit_list_back.svg',
                          width: 24,
                          height: 24,
                        ),
                        trailingTooltip: S.current.backLabel,
                        onTrailingPressed: cubit.requestBack,
                        isTrailingActive:
                            state.catalogStatus != RequestStatus.loading &&
                            state.submissionStatus != RequestStatus.loading,
                      ),
                      Expanded(
                        child: Stack(
                          children: [
                            AbsorbPointer(
                              absorbing:
                                  state.submissionStatus ==
                                  RequestStatus.loading,
                              child: LoanCorrectionContent(state: state),
                            ),
                            Positioned(
                              left: 16,
                              bottom: 16,
                              child: AbsorbPointer(
                                absorbing:
                                    state.submissionStatus ==
                                    RequestStatus.loading,
                                child: AppAssistantButton(
                                  onPressed: cubit.requestUnavailable,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      if (state.showFooter)
                        AbsorbPointer(
                          absorbing:
                              state.submissionStatus == RequestStatus.loading,
                          child: DepositRequestFooter(
                            termsAccepted: state.termsAccepted,
                            onTermsChanged: cubit.updateTermsAcceptance,
                            termsLabel: S.current.loanDeferralTerms,
                            termsPrompt: S.current.loanDeferralTermsPrompt,
                            onTermsRequested: cubit.requestTerms,
                            onSubmit: cubit.submitCorrections,
                            isLoading:
                                state.submissionStatus == RequestStatus.loading,
                            isActive: state.canSubmit,
                            submitLabel: S.current.loanCorrectionSubmit,
                            bottomPadding: 14,
                          ),
                        ),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
