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
import 'package:pishkhan_mobile/shared/widgets/flow_exit_sheet.dart';

import '../../request/widgets/loan_information_sheet.dart';
import '../../shared/widgets/loan_service_result_sheet.dart';
import '../cubit/deposit_credit_cubit.dart';
import '../widgets/deposit_credit_content.dart';
import '../widgets/deposit_credit_sources_sheet.dart';
import '../widgets/deposit_credit_footer.dart';

class DepositCreditScreen extends StatefulWidget {
  const DepositCreditScreen({super.key});
  @override
  State<DepositCreditScreen> createState() => _DepositCreditScreenState();
}

class _DepositCreditScreenState extends State<DepositCreditScreen> {
  final _scrollController = ScrollController();
  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void _scrollToStart(BuildContext context, DepositCreditState state) {
    FocusManager.instance.primaryFocus?.unfocus();
    // The existing scroll view is attached before a rendered Next/Back action.
    // Reset before the next step's first visible frame.
    if (_scrollController.hasClients) _scrollController.jumpTo(0);
  }

  void _showFailure(BuildContext context, DepositCreditState state) {
    avpSnackBar(
      context: context,
      type: AvpSnackBarType.error,
      message: state.message!,
    );
  }

  Future<void> _handleEffect(
    BuildContext context,
    DepositCreditState state,
  ) async {
    final cubit = context.read<DepositCreditCubit>();
    if (state.effect != DepositCreditEffect.back) cubit.consumeInteraction();
    switch (state.effect!) {
      case DepositCreditEffect.sources:
        await showAppServiceSheet<void>(
          context,
          DepositCreditSourcesSheet(allocations: state.allocations),
        );
      case DepositCreditEffect.receipt:
        final result = await showAppServiceSheet<DepositCreditReceiptAction>(
          context,
          LoanServiceResultSheet(
            title: S.current.guaranteeSuccess,
            body: S.current.depositCreditReceipt,
            trackingId: state.receipt!.trackingId,
            primaryLabel: S.current.depositCreditReports,
            onCopy: cubit.requestCopyTracking,
            onPrimary: () => Navigator.of(
              context,
              rootNavigator: true,
            ).pop(DepositCreditReceiptAction.reports),
            onBack: () => Navigator.of(
              context,
              rootNavigator: true,
            ).pop(DepositCreditReceiptAction.back),
            backFlex: 137,
            primaryFlex: 186,
          ),
        );
        if (context.mounted) cubit.applyReceiptResult(result);
      case DepositCreditEffect.terms:
        await showAppServiceSheet<void>(
          context,
          LoanInformationSheet(
            title: S.current.loanDeferralTerms,
            body: state.catalog!.terms!,
          ),
        );
      case DepositCreditEffect.termsUnavailable:
        avpSnackBar(
          context: context,
          type: AvpSnackBarType.error,
          message: S.current.issuanceTermsUnavailable,
        );
      case DepositCreditEffect.help:
        await showAppServiceSheet<void>(
          context,
          LoanInformationSheet(
            title: S.current.depositCreditTitle,
            body: S.current.depositCreditDestinationIntro,
          ),
        );
      case DepositCreditEffect.unavailable:
        avpSnackBar(
          context: context,
          type: AvpSnackBarType.error,
          message: S.current.loanRequestUnavailable,
        );
      case DepositCreditEffect.copyTracking:
        await Clipboard.setData(ClipboardData(text: state.receipt!.trackingId));
      case DepositCreditEffect.confirmExit:
        final result = await showFlowExitSheet(context);
        if (context.mounted) cubit.applyExitConfirmation(result);
      case DepositCreditEffect.back:
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (context.mounted) NavigationActions.back(context);
        });
      case DepositCreditEffect.home:
        context.go(AppRoutes.home);
      case DepositCreditEffect.reports:
        context.go(AppRoutes.requestReports);
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => DepositCreditCubit()..fetchDeposits(),
      child: MultiBlocListener(
        listeners: [
          BlocListener<DepositCreditCubit, DepositCreditState>(
            listenWhen: (previous, current) => previous.step != current.step,
            listener: _scrollToStart,
          ),
          BlocListener<DepositCreditCubit, DepositCreditState>(
            listenWhen: (previous, current) =>
                previous.catalogStatus != current.catalogStatus &&
                current.catalogStatus == RequestStatus.failure,
            listener: _showFailure,
          ),
          BlocListener<DepositCreditCubit, DepositCreditState>(
            listenWhen: (previous, current) =>
                previous.submissionStatus != current.submissionStatus &&
                current.submissionStatus == RequestStatus.failure,
            listener: _showFailure,
          ),
          BlocListener<DepositCreditCubit, DepositCreditState>(
            listenWhen: (previous, current) =>
                previous.effect != current.effect && current.effect != null,
            listener: _handleEffect,
          ),
        ],
        child: BlocBuilder<DepositCreditCubit, DepositCreditState>(
          builder: (context, state) {
            final cubit = context.read<DepositCreditCubit>();
            return PopScope(
              canPop: state.effect == DepositCreditEffect.back,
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
                        title: S.current.depositCreditTitle,
                        leadingAction: AppTopBarAction(
                          asset:
                              '${AppConstants.baseImage}loan_estimate_help.svg',
                          tooltip: S.current.depositCreditTitle,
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
                                      RequestStatus.loading ||
                                  state.submissionStatus ==
                                      RequestStatus.success,
                              child: DepositCreditContent(
                                state: state,
                                scrollController: _scrollController,
                              ),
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
                      if (state.catalogStatus == RequestStatus.success)
                        DepositCreditFooter(state: state),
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
