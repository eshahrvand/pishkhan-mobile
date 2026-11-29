import 'package:pishkhan_mobile/core/config/constant.dart';
import 'package:avp_ui/avp_ui.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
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
import '../cubit/loan_deferral_cubit.dart';
import '../widgets/loan_deferral_card.dart';
import '../widgets/loan_deferral_confirmation_sheet.dart';
import '../../shared/widgets/loan_details_sheet.dart';
import '../widgets/loan_deferral_receipt_sheet.dart';

class LoanDeferralScreen extends StatelessWidget {
  const LoanDeferralScreen({super.key, this.initialLoanNumber});
  final String? initialLoanNumber;

  void _showFailure(BuildContext context, LoanDeferralState state) {
    avpSnackBar(
      context: context,
      type: AvpSnackBarType.error,
      message: state.message!,
    );
  }

  Future<void> _handleEffect(
    BuildContext context,
    LoanDeferralState state,
  ) async {
    final cubit = context.read<LoanDeferralCubit>();
    if (state.effect != LoanDeferralEffect.back) cubit.consumeInteraction();
    switch (state.effect!) {
      case LoanDeferralEffect.details:
        await showAppServiceSheet<void>(
          context,
          LoanDetailsSheet(
            loan: state.detailsLoan!,
            remainingColor: AppPalette.warning500,
          ),
        );
      case LoanDeferralEffect.confirmation:
        final result = await showAppServiceSheet<bool>(
          context,
          BlocProvider.value(
            value: cubit,
            child: const LoanDeferralConfirmationSheet(),
          ),
          isDismissible: false,
        );
        if (context.mounted) cubit.applyConfirmationResult(result);
      case LoanDeferralEffect.receipt:
        final result = await showAppServiceSheet<LoanDeferralReceiptAction>(
          context,
          LoanDeferralReceiptSheet(
            receipt: state.receipt!,
            onCopy: cubit.requestCopyTracking,
          ),
        );
        if (context.mounted) cubit.applyReceiptResult(result);
      case LoanDeferralEffect.terms:
        await showAppServiceSheet<void>(
          context,
          LoanInformationSheet(
            title: S.current.loanDeferralTerms,
            body: state.catalog!.terms!,
          ),
        );
      case LoanDeferralEffect.termsUnavailable:
        avpSnackBar(
          context: context,
          type: AvpSnackBarType.error,
          message: S.current.issuanceTermsUnavailable,
        );
      case LoanDeferralEffect.help:
        await showAppServiceSheet<void>(
          context,
          LoanInformationSheet(
            title: S.current.dashboardDeferLoan,
            body: S.current.loanDeferralIntro,
          ),
        );
      case LoanDeferralEffect.unavailable:
        avpSnackBar(
          context: context,
          type: AvpSnackBarType.error,
          message: S.current.loanRequestUnavailable,
        );
      case LoanDeferralEffect.copyTracking:
        await Clipboard.setData(ClipboardData(text: state.receipt!.trackingId));
      case LoanDeferralEffect.confirmExit:
        final result = await showFlowExitSheet(context);
        if (context.mounted) cubit.applyExitConfirmation(result);
      case LoanDeferralEffect.back:
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (context.mounted) NavigationActions.back(context);
        });
      case LoanDeferralEffect.home:
        context.go(AppRoutes.home);
      case LoanDeferralEffect.reports:
        context.go(AppRoutes.requestReports);
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) =>
          LoanDeferralCubit(initialLoanNumber: initialLoanNumber)..fetchLoans(),
      child: MultiBlocListener(
        listeners: [
          BlocListener<LoanDeferralCubit, LoanDeferralState>(
            listenWhen: (previous, current) =>
                previous.catalogStatus != current.catalogStatus &&
                current.catalogStatus == RequestStatus.failure,
            listener: _showFailure,
          ),
          BlocListener<LoanDeferralCubit, LoanDeferralState>(
            listenWhen: (previous, current) =>
                previous.submissionStatus != current.submissionStatus &&
                current.submissionStatus == RequestStatus.failure,
            listener: _showFailure,
          ),
          BlocListener<LoanDeferralCubit, LoanDeferralState>(
            listenWhen: (previous, current) =>
                previous.effect != current.effect && current.effect != null,
            listener: _handleEffect,
          ),
        ],
        child: BlocBuilder<LoanDeferralCubit, LoanDeferralState>(
          builder: (context, state) {
            final cubit = context.read<LoanDeferralCubit>();
            return PopScope(
              canPop: state.effect == LoanDeferralEffect.back,
              onPopInvokedWithResult: (didPop, result) {
                if (!didPop &&
                    state.submissionStatus != RequestStatus.loading &&
                    state.catalogStatus != RequestStatus.loading) {
                  cubit.requestBack();
                }
              },
              child: Scaffold(
                backgroundColor: context.colors.surfaceSubtle,
                body: SafeArea(
                  child: Column(
                    children: [
                      AppTopBar(
                        title: S.current.dashboardDeferLoan,
                        leadingAction: AppTopBarAction(
                          asset:
                              '${AppConstants.baseImage}loan_estimate_help.svg',
                          tooltip: S.current.dashboardDeferLoan,
                          onPressed: cubit.requestHelp,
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
                            state.submissionStatus != RequestStatus.loading &&
                            state.catalogStatus != RequestStatus.loading,
                      ),
                      Expanded(
                        child: Stack(
                          children: [
                            ListView(
                              padding: const EdgeInsets.fromLTRB(
                                16,
                                16,
                                16,
                                76,
                              ),
                              children: [
                                Text(
                                  S.current.loanDeferralIntro,
                                  textAlign: TextAlign.justify,
                                  style: AppTypography.bodyMedium.copyWith(
                                    height: 20 / 14,
                                    letterSpacing: 0,
                                    color: context.colors.textPrimary,
                                  ),
                                ),
                                const SizedBox(height: 20),
                                if (state.catalogStatus ==
                                    RequestStatus.loading)
                                  const Center(
                                    child: CircularProgressIndicator(),
                                  ),
                                if (state.catalogStatus ==
                                    RequestStatus.failure)
                                  AppButton(
                                    label: S.current.loanDeferralRetry,
                                    onPressed: cubit.fetchLoans,
                                  ),
                                if (state.catalogStatus ==
                                        RequestStatus.success &&
                                    state.catalog!.loans.isEmpty)
                                  Text(
                                    S.current.loanDeferralEmpty,
                                    style: AppTypography.bodyMedium,
                                  ),
                                for (final loan
                                    in state.catalog?.loans ?? []) ...[
                                  LoanDeferralCard(
                                    loan: loan,
                                    selected: state.loan == loan,
                                    onSelected: () => cubit.selectLoan(loan),
                                    onDetails: () => cubit.requestDetails(loan),
                                  ),
                                  const SizedBox(height: 12),
                                ],
                              ],
                            ),
                            Positioned(
                              left: 16,
                              bottom: 16,
                              child: AppAssistantButton(
                                onPressed: cubit.requestUnavailable,
                              ),
                            ),
                          ],
                        ),
                      ),
                      DepositRequestFooter(
                        termsAccepted: state.termsAccepted,
                        termsLabel: S.current.loanDeferralTerms,
                        termsPrompt: S.current.loanDeferralTermsPrompt,
                        onTermsChanged: cubit.updateTermsAcceptance,
                        onTermsRequested: cubit.requestTerms,
                        onSubmit: cubit.requestConfirmation,
                        isLoading:
                            state.submissionStatus == RequestStatus.loading,
                        isActive: state.canSubmit,
                        submitLabel: S.current.loanDeferralSubmit,
                        bottomPadding: 14,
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
