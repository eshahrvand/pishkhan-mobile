import 'package:avp_ui/avp_ui.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pishkhan_mobile/core/config/constant.dart';
import 'package:pishkhan_mobile/core/enums/request_status.dart';
import 'package:pishkhan_mobile/core/router/navigation_actions.dart';
import 'package:pishkhan_mobile/generated/l10n.dart';
import 'package:pishkhan_mobile/shared/widgets/app_assistant_button.dart';
import 'package:pishkhan_mobile/shared/widgets/app_top_bar.dart';
import 'package:pishkhan_mobile/shared/widgets/app_top_bar_action.dart';
import 'package:pishkhan_mobile/shared/widgets/app_service_sheet.dart';

import '../../request/widgets/loan_information_sheet.dart';
import '../cubit/support_reports_cubit.dart';
import '../widgets/support_reports_list.dart';
import '../widgets/support_reports_tabs.dart';
import '../widgets/support_report_return_sheet.dart';

class SupportReportsScreen extends StatefulWidget {
  const SupportReportsScreen({super.key});
  @override
  State<SupportReportsScreen> createState() => _SupportReportsScreenState();
}

class _SupportReportsScreenState extends State<SupportReportsScreen> {
  final _scrollController = ScrollController();
  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void _scrollToStart(BuildContext context, SupportReportsState state) {
    if (_scrollController.hasClients) {
      _scrollController.jumpTo(0);
    }
  }

  void _showFailure(BuildContext context, SupportReportsState state) {
    avpSnackBar(
      context: context,
      type: AvpSnackBarType.error,
      message: state.message!,
    );
  }

  Future<void> _handleEffect(
    BuildContext context,
    SupportReportsState state,
  ) async {
    final cubit = context.read<SupportReportsCubit>();
    if (state.effect != SupportReportsEffect.back) {
      cubit.consumeInteraction();
    }
    switch (state.effect!) {
      case SupportReportsEffect.confirmation:
        await showAppServiceSheet<void>(
          context,
          BlocProvider.value(
            value: cubit,
            child: const SupportReportReturnSheet(),
          ),
          isDismissible: false,
        );
      case SupportReportsEffect.closeConfirmation:
        Navigator.of(context, rootNavigator: true).pop();
      case SupportReportsEffect.help:
        await showAppServiceSheet<void>(
          context,
          LoanInformationSheet(
            title: S.current.supportReportsTitle,
            body:
                '${S.current.supportReportsReceivedIntro}\n${S.current.supportReportsSentIntro}',
          ),
        );
      case SupportReportsEffect.unavailable:
        avpSnackBar(
          context: context,
          type: AvpSnackBarType.error,
          message: S.current.loanRequestUnavailable,
        );
      case SupportReportsEffect.back:
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (context.mounted) {
            NavigationActions.back(context);
          }
        });
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => SupportReportsCubit()..fetchReports(),
      child: MultiBlocListener(
        listeners: [
          BlocListener<SupportReportsCubit, SupportReportsState>(
            listenWhen: (previous, current) => previous.tab != current.tab,
            listener: _scrollToStart,
          ),
          BlocListener<SupportReportsCubit, SupportReportsState>(
            listenWhen: (previous, current) =>
                previous.catalogStatus != current.catalogStatus &&
                current.catalogStatus == RequestStatus.failure,
            listener: _showFailure,
          ),
          BlocListener<SupportReportsCubit, SupportReportsState>(
            listenWhen: (previous, current) =>
                previous.returnStatus != current.returnStatus &&
                current.returnStatus == RequestStatus.failure,
            listener: _showFailure,
          ),
          BlocListener<SupportReportsCubit, SupportReportsState>(
            listenWhen: (previous, current) =>
                previous.effect != current.effect && current.effect != null,
            listener: _handleEffect,
          ),
        ],
        child: BlocBuilder<SupportReportsCubit, SupportReportsState>(
          builder: (context, state) {
            final cubit = context.read<SupportReportsCubit>();
            return PopScope(
              canPop: state.effect == SupportReportsEffect.back,
              onPopInvokedWithResult: (didPop, result) {
                if (!didPop &&
                    state.catalogStatus != RequestStatus.loading &&
                    state.returnStatus != RequestStatus.loading) {
                  cubit.requestBack();
                }
              },
              child: Scaffold(
                backgroundColor: context.colors.surfaceSubtle,
                body: SafeArea(
                  child: Column(
                    children: [
                      AppTopBar(
                        title: S.current.supportReportsTitle,
                        leadingAction: AppTopBarAction(
                          asset:
                              '${AppConstants.baseImage}loan_estimate_help.svg',
                          tooltip: S.current.supportReportsTitle,
                          onPressed: cubit.requestHelp,
                          isActive: state.returnStatus != RequestStatus.loading,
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
                            state.returnStatus != RequestStatus.loading,
                      ),
                      Padding(
                        padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
                        child: SupportReportsTabs(
                          selected: state.tab,
                          hasReports: state.visibleReports.isNotEmpty,
                          enabled:
                              state.catalogStatus == RequestStatus.success &&
                              state.returnStatus != RequestStatus.loading,
                          onSelected: cubit.selectTab,
                        ),
                      ),
                      Expanded(
                        child: Stack(
                          children: [
                            AbsorbPointer(
                              absorbing:
                                  state.catalogStatus ==
                                      RequestStatus.loading ||
                                  state.returnStatus == RequestStatus.loading,
                              child: SupportReportsList(
                                state: state,
                                scrollController: _scrollController,
                              ),
                            ),
                            Positioned(
                              left: 16,
                              bottom: 16,
                              child: AbsorbPointer(
                                absorbing:
                                    state.returnStatus == RequestStatus.loading,
                                child: AppAssistantButton(
                                  onPressed: cubit.requestUnavailable,
                                ),
                              ),
                            ),
                          ],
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
