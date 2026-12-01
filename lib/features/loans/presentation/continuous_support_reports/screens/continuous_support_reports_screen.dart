import 'package:avp_ui/avp_ui.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pishkhan_mobile/core/config/constant.dart';
import 'package:pishkhan_mobile/core/enums/request_status.dart';
import 'package:pishkhan_mobile/generated/l10n.dart';
import 'package:pishkhan_mobile/shared/widgets/app_top_bar.dart';
import 'package:pishkhan_mobile/shared/widgets/app_assistant_button.dart';

import '../cubit/continuous_support_reports_cubit.dart';
import '../widgets/continuous_reports_list.dart';
import '../widgets/continuous_reports_interaction_listener.dart';

class ContinuousSupportReportsScreen extends StatefulWidget {
  const ContinuousSupportReportsScreen({super.key});
  @override
  State<ContinuousSupportReportsScreen> createState() =>
      _ContinuousSupportReportsScreenState();
}

class _ContinuousSupportReportsScreenState
    extends State<ContinuousSupportReportsScreen> {
  final _controller = ScrollController();
  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _synchronizeScroll(
    BuildContext context,
    ContinuousSupportReportsState state,
  ) {
    if (_controller.hasClients) {
      _controller.jumpTo(0);
    }
  }

  void _showFailure(BuildContext context, ContinuousSupportReportsState state) {
    avpSnackBar(
      context: context,
      type: AvpSnackBarType.error,
      message: state.message!,
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => ContinuousSupportReportsCubit()..fetchReports(),
      child: MultiBlocListener(
        listeners: [
          const ContinuousReportsInteractionListener(),
          BlocListener<
            ContinuousSupportReportsCubit,
            ContinuousSupportReportsState
          >(
            listenWhen: (p, c) => p.showOccurrences != c.showOccurrences,
            listener: _synchronizeScroll,
          ),
          BlocListener<
            ContinuousSupportReportsCubit,
            ContinuousSupportReportsState
          >(
            listenWhen: (p, c) =>
                p.catalogStatus != c.catalogStatus &&
                c.catalogStatus == RequestStatus.failure,
            listener: _showFailure,
          ),
          BlocListener<
            ContinuousSupportReportsCubit,
            ContinuousSupportReportsState
          >(
            listenWhen: (p, c) =>
                p.occurrenceStatus != c.occurrenceStatus &&
                c.occurrenceStatus == RequestStatus.failure,
            listener: _showFailure,
          ),
          BlocListener<
            ContinuousSupportReportsCubit,
            ContinuousSupportReportsState
          >(
            listenWhen: (p, c) =>
                p.planStatus != c.planStatus &&
                c.planStatus == RequestStatus.failure,
            listener: _showFailure,
          ),
        ],
        child:
            BlocBuilder<
              ContinuousSupportReportsCubit,
              ContinuousSupportReportsState
            >(
              builder: (context, state) {
                final cubit = context.read<ContinuousSupportReportsCubit>();
                return PopScope(
                  canPop: state.effect == ContinuousReportsEffect.back,
                  onPopInvokedWithResult: (didPop, result) {
                    if (!didPop &&
                        state.catalogStatus != RequestStatus.loading &&
                        state.occurrenceStatus != RequestStatus.loading &&
                        state.planStatus != RequestStatus.loading) {
                      cubit.requestBack();
                    }
                  },
                  child: Scaffold(
                    backgroundColor: context.colors.surfaceSubtle,
                    body: SafeArea(
                      child: Column(
                        children: [
                          AppTopBar(
                            title: state.showOccurrences
                                ? S.current.continuousDetailsTitle
                                : S.current.continuousReportsTitle,
                            showLeadingActions: false,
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
                                state.occurrenceStatus !=
                                    RequestStatus.loading &&
                                state.planStatus != RequestStatus.loading,
                          ),
                          Expanded(
                            child: Stack(
                              children: [
                                AbsorbPointer(
                                  absorbing:
                                      state.catalogStatus ==
                                          RequestStatus.loading ||
                                      state.occurrenceStatus ==
                                          RequestStatus.loading ||
                                      state.planStatus == RequestStatus.loading,
                                  child: ContinuousReportsList(
                                    state: state,
                                    controller: _controller,
                                  ),
                                ),
                                Positioned(
                                  left: 16,
                                  bottom: 16,
                                  child: AbsorbPointer(
                                    absorbing:
                                        state.occurrenceStatus ==
                                            RequestStatus.loading ||
                                        state.planStatus ==
                                            RequestStatus.loading,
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
