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
import '../../shared/widgets/loan_service_result_sheet.dart';
import '../cubit/guarantee_documents_cubit.dart';
import '../widgets/guarantee_document_details_sheet.dart';
import '../widgets/guarantee_documents_content.dart';
import '../widgets/guarantee_document_tabs.dart';
import '../widgets/guarantee_manual_sheet.dart';

class GuaranteeDocumentsScreen extends StatefulWidget {
  const GuaranteeDocumentsScreen({super.key});
  @override
  State<GuaranteeDocumentsScreen> createState() =>
      _GuaranteeDocumentsScreenState();
}

class _GuaranteeDocumentsScreenState extends State<GuaranteeDocumentsScreen> {
  final _scrollController = ScrollController();
  void _scrollToStart(BuildContext context, GuaranteeDocumentsState state) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted && _scrollController.hasClients) _scrollController.jumpTo(0);
    });
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void _showFailure(BuildContext context, GuaranteeDocumentsState state) {
    avpSnackBar(
      context: context,
      type: AvpSnackBarType.error,
      message: state.message!,
    );
  }

  Future<void> _handleEffect(
    BuildContext context,
    GuaranteeDocumentsState state,
  ) async {
    final cubit = context.read<GuaranteeDocumentsCubit>();
    if (state.effect != GuaranteeDocumentsEffect.back) {
      cubit.consumeInteraction();
    }
    switch (state.effect!) {
      case GuaranteeDocumentsEffect.manualEntry:
        final result = await showAppServiceSheet<GuaranteeManualResult>(
          context,
          BlocProvider.value(value: cubit, child: const GuaranteeManualSheet()),
          isDismissible: false,
        );
        if (context.mounted) cubit.applyManualResult(result);
      case GuaranteeDocumentsEffect.manualSubmitted:
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (context.mounted) {
            Navigator.of(
              context,
              rootNavigator: true,
            ).pop(GuaranteeManualResult.submitted);
          }
        });
      case GuaranteeDocumentsEffect.receipt:
        final result = await showAppServiceSheet<GuaranteeReceiptAction>(
          context,
          LoanServiceResultSheet(
            title: S.current.guaranteeSuccess,
            body: S.current.guaranteeReceipt,
            trackingId: state.receipt!.trackingId,
            onCopy: cubit.requestCopyTracking,
            primaryLabel: S.current.guaranteeReports,
            onPrimary: () => Navigator.of(
              context,
              rootNavigator: true,
            ).pop(GuaranteeReceiptAction.reports),
            onBack: () => Navigator.of(
              context,
              rootNavigator: true,
            ).pop(GuaranteeReceiptAction.back),
          ),
        );
        if (context.mounted) cubit.applyReceiptResult(result);
      case GuaranteeDocumentsEffect.details:
        await showAppServiceSheet<void>(
          context,
          GuaranteeDocumentDetailsSheet(document: state.detailsDocument!),
        );
      case GuaranteeDocumentsEffect.terms:
        await showAppServiceSheet<void>(
          context,
          LoanInformationSheet(
            title: S.current.loanDeferralTerms,
            body: state.catalog!.terms!,
          ),
        );
      case GuaranteeDocumentsEffect.termsUnavailable:
        avpSnackBar(
          context: context,
          type: AvpSnackBarType.error,
          message: S.current.issuanceTermsUnavailable,
        );
      case GuaranteeDocumentsEffect.help:
        await showAppServiceSheet<void>(
          context,
          LoanInformationSheet(
            title: S.current.guaranteeTitle,
            body: S.current.guaranteeReadyIntro,
          ),
        );
      case GuaranteeDocumentsEffect.unavailable:
        avpSnackBar(
          context: context,
          type: AvpSnackBarType.error,
          message: S.current.loanRequestUnavailable,
        );
      case GuaranteeDocumentsEffect.copyTracking:
        await Clipboard.setData(ClipboardData(text: state.receipt!.trackingId));
      case GuaranteeDocumentsEffect.confirmExit:
        final result = await showFlowExitSheet(context);
        if (context.mounted) cubit.applyExitConfirmation(result);
      case GuaranteeDocumentsEffect.back:
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (context.mounted) NavigationActions.back(context);
        });
      case GuaranteeDocumentsEffect.home:
        context.go(AppRoutes.home);
      case GuaranteeDocumentsEffect.reports:
        context.go(AppRoutes.requestReports);
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => GuaranteeDocumentsCubit()..fetchDocuments(),
      child: MultiBlocListener(
        listeners: [
          BlocListener<GuaranteeDocumentsCubit, GuaranteeDocumentsState>(
            listenWhen: (previous, current) => previous.tab != current.tab,
            listener: _scrollToStart,
          ),
          BlocListener<GuaranteeDocumentsCubit, GuaranteeDocumentsState>(
            listenWhen: (previous, current) =>
                previous.catalogStatus != current.catalogStatus &&
                current.catalogStatus == RequestStatus.failure,
            listener: _showFailure,
          ),
          BlocListener<GuaranteeDocumentsCubit, GuaranteeDocumentsState>(
            listenWhen: (previous, current) =>
                previous.inquiryStatus != current.inquiryStatus &&
                current.inquiryStatus == RequestStatus.failure,
            listener: _showFailure,
          ),
          BlocListener<GuaranteeDocumentsCubit, GuaranteeDocumentsState>(
            listenWhen: (previous, current) =>
                previous.submissionStatus != current.submissionStatus &&
                current.submissionStatus == RequestStatus.failure,
            listener: _showFailure,
          ),
          BlocListener<GuaranteeDocumentsCubit, GuaranteeDocumentsState>(
            listenWhen: (previous, current) =>
                previous.effect != current.effect && current.effect != null,
            listener: _handleEffect,
          ),
        ],
        child: BlocBuilder<GuaranteeDocumentsCubit, GuaranteeDocumentsState>(
          builder: (context, state) {
            final cubit = context.read<GuaranteeDocumentsCubit>();
            return PopScope(
              canPop: state.effect == GuaranteeDocumentsEffect.back,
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
                        title: S.current.guaranteeTitle,
                        leadingAction: AppTopBarAction(
                          asset:
                              '${AppConstants.baseImage}loan_estimate_help.svg',
                          tooltip: S.current.guaranteeTitle,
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
                      AbsorbPointer(
                        absorbing:
                            state.submissionStatus == RequestStatus.loading,
                        child: Padding(
                          padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
                          child: GuaranteeDocumentTabs(
                            selected: state.tab,
                            onSelected: cubit.selectTab,
                            enabled:
                                state.catalogStatus == RequestStatus.success,
                          ),
                        ),
                      ),
                      Expanded(
                        child: Stack(
                          children: [
                            AbsorbPointer(
                              absorbing:
                                  state.submissionStatus ==
                                  RequestStatus.loading,
                              child: GuaranteeDocumentsContent(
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
                            onSubmit: cubit.submitSelectedDocuments,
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
