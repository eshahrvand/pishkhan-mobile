import 'package:avp_ui/avp_ui.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pishkhan_mobile/core/config/constant.dart';
import 'package:pishkhan_mobile/core/enums/request_status.dart';
import 'package:pishkhan_mobile/generated/l10n.dart';
import 'package:pishkhan_mobile/shared/widgets/app_assistant_button.dart';
import 'package:pishkhan_mobile/shared/widgets/app_top_bar.dart';
import 'package:pishkhan_mobile/shared/widgets/app_top_bar_action.dart';

import '../cubit/supporter_cubit.dart';
import '../widgets/supporter_content.dart';

import '../widgets/supporter_footer.dart';
import '../widgets/supporter_interaction_listener.dart';

class SupporterScreen extends StatefulWidget {
  const SupporterScreen({super.key, this.initialDepositNumber});
  final String? initialDepositNumber;
  @override
  State<SupporterScreen> createState() => _SupporterScreenState();
}

class _SupporterScreenState extends State<SupporterScreen> {
  final _scrollController = ScrollController();
  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void _scrollToStart(BuildContext context, SupporterState state) {
    FocusManager.instance.primaryFocus?.unfocus();
    // The existing scroll view is attached before a rendered Next/Back action.
    // Reset before the next step's first visible frame.
    if (_scrollController.hasClients) {
      _scrollController.jumpTo(0);
    }
  }

  void _showFailure(BuildContext context, SupporterState state) {
    avpSnackBar(
      context: context,
      type: AvpSnackBarType.error,
      message: state.message!,
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) =>
          SupporterCubit(initialDepositNumber: widget.initialDepositNumber)
            ..fetchDeposits(),
      child: MultiBlocListener(
        listeners: [
          const SupporterInteractionListener(),
          BlocListener<SupporterCubit, SupporterState>(
            listenWhen: (previous, current) => previous.step != current.step,
            listener: _scrollToStart,
          ),
          BlocListener<SupporterCubit, SupporterState>(
            listenWhen: (previous, current) =>
                previous.catalogStatus != current.catalogStatus &&
                current.catalogStatus == RequestStatus.failure,
            listener: _showFailure,
          ),
          BlocListener<SupporterCubit, SupporterState>(
            listenWhen: (previous, current) =>
                previous.inquiryStatus != current.inquiryStatus &&
                current.inquiryStatus == RequestStatus.failure,
            listener: _showFailure,
          ),
          BlocListener<SupporterCubit, SupporterState>(
            listenWhen: (previous, current) =>
                previous.csvReadStatus != current.csvReadStatus &&
                current.csvReadStatus == RequestStatus.failure,
            listener: _showFailure,
          ),
          BlocListener<SupporterCubit, SupporterState>(
            listenWhen: (previous, current) =>
                previous.importStatus != current.importStatus &&
                current.importStatus == RequestStatus.failure,
            listener: _showFailure,
          ),
          BlocListener<SupporterCubit, SupporterState>(
            listenWhen: (previous, current) =>
                previous.templateStatus != current.templateStatus &&
                current.templateStatus == RequestStatus.failure,
            listener: _showFailure,
          ),
          BlocListener<SupporterCubit, SupporterState>(
            listenWhen: (previous, current) =>
                previous.submissionStatus != current.submissionStatus &&
                current.submissionStatus == RequestStatus.failure,
            listener: _showFailure,
          ),
        ],
        child: BlocBuilder<SupporterCubit, SupporterState>(
          builder: (context, state) {
            final cubit = context.read<SupporterCubit>();
            return PopScope(
              canPop: state.effect == SupporterEffect.back,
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
                        title: S.current.supporterTitle,
                        leadingAction: AppTopBarAction(
                          asset:
                              '${AppConstants.baseImage}loan_estimate_help.svg',
                          tooltip: S.current.supporterTitle,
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
                              child: SupporterContent(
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
                        SupporterFooter(state: state),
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
