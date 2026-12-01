import 'package:avp_ui/avp_ui.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pishkhan_mobile/core/config/constant.dart';
import 'package:pishkhan_mobile/core/enums/request_status.dart';
import 'package:pishkhan_mobile/generated/l10n.dart';
import 'package:pishkhan_mobile/shared/widgets/app_top_bar.dart';
import 'package:pishkhan_mobile/shared/widgets/app_top_bar_action.dart';
import 'package:pishkhan_mobile/shared/widgets/app_assistant_button.dart';

import '../cubit/continuous_support_cubit.dart';
import '../widgets/continuous_labels.dart';
import '../widgets/continuous_interaction_listener.dart';
import '../widgets/continuous_identity_form.dart';
import '../widgets/continuous_schedule_form.dart';
import '../widgets/continuous_review.dart';
import '../widgets/continuous_footer.dart';

class ContinuousSupportScreen extends StatefulWidget {
  const ContinuousSupportScreen({super.key});
  @override
  State<ContinuousSupportScreen> createState() =>
      _ContinuousSupportScreenState();
}

class _ContinuousSupportScreenState extends State<ContinuousSupportScreen> {
  final _controller = ScrollController();
  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _synchronizeScroll(BuildContext context, ContinuousSupportState state) {
    FocusManager.instance.primaryFocus?.unfocus();
    if (_controller.hasClients) {
      _controller.jumpTo(0);
    }
  }

  void _showFailure(BuildContext context, ContinuousSupportState state) {
    avpSnackBar(
      context: context,
      type: AvpSnackBarType.error,
      message: state.message!,
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => ContinuousSupportCubit()..fetchCatalog(),
      child: MultiBlocListener(
        listeners: [
          const ContinuousInteractionListener(),
          BlocListener<ContinuousSupportCubit, ContinuousSupportState>(
            listenWhen: (p, c) => p.step != c.step,
            listener: _synchronizeScroll,
          ),
          BlocListener<ContinuousSupportCubit, ContinuousSupportState>(
            listenWhen: (p, c) =>
                p.catalogStatus != c.catalogStatus &&
                c.catalogStatus == RequestStatus.failure,
            listener: _showFailure,
          ),
          BlocListener<ContinuousSupportCubit, ContinuousSupportState>(
            listenWhen: (p, c) =>
                p.inquiryStatus != c.inquiryStatus &&
                c.inquiryStatus == RequestStatus.failure,
            listener: _showFailure,
          ),
          BlocListener<ContinuousSupportCubit, ContinuousSupportState>(
            listenWhen: (p, c) =>
                p.submissionStatus != c.submissionStatus &&
                c.submissionStatus == RequestStatus.failure,
            listener: _showFailure,
          ),
        ],
        child: BlocBuilder<ContinuousSupportCubit, ContinuousSupportState>(
          builder: (context, state) {
            final cubit = context.read<ContinuousSupportCubit>();
            return PopScope(
              canPop: state.effect == ContinuousEffect.back,
              onPopInvokedWithResult: (didPop, result) {
                if (!didPop &&
                    state.catalogStatus != RequestStatus.loading &&
                    state.inquiryStatus != RequestStatus.loading &&
                    state.submissionStatus != RequestStatus.loading) {
                  cubit.requestBack();
                }
              },
              child: Scaffold(
                backgroundColor: context.colors.surfaceSubtle,
                body: SafeArea(
                  child: Stack(
                    children: [
                      Column(
                        children: [
                          AppTopBar(
                            title: S.current.continuousTitle,
                            leadingAction: AppTopBarAction(
                              asset:
                                  '${AppConstants.baseImage}loan_estimate_help.svg',
                              tooltip: S.current.continuousTitle,
                              onPressed: cubit.requestUnavailable,
                              isActive:
                                  state.submissionStatus !=
                                  RequestStatus.loading,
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
                                state.inquiryStatus != RequestStatus.loading &&
                                state.submissionStatus != RequestStatus.loading,
                          ),
                          Expanded(
                            child: state.catalogStatus != RequestStatus.success
                                ? Center(
                                    child: AppButton(
                                      label: S.current.dashboardRetry,
                                      isLoading:
                                          state.catalogStatus ==
                                          RequestStatus.loading,
                                      onPressed: cubit.fetchCatalog,
                                    ),
                                  )
                                : AbsorbPointer(
                                    absorbing:
                                        state.inquiryStatus ==
                                            RequestStatus.loading ||
                                        state.submissionStatus ==
                                            RequestStatus.loading ||
                                        state.submissionStatus ==
                                            RequestStatus.success,
                                    child: SingleChildScrollView(
                                      controller: _controller,
                                      padding: const EdgeInsets.fromLTRB(
                                        16,
                                        16,
                                        16,
                                        24,
                                      ),
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.stretch,
                                        children: [
                                          AppStepper(
                                            currentStep: state.step.index + 1,
                                            totalSteps: 3,
                                            title: continuousStepTitle(
                                              state.step,
                                            ),
                                            supportingText: continuousStepNext(
                                              state.step,
                                            ),
                                          ),
                                          const SizedBox(height: 26),
                                          switch (state.step) {
                                            ContinuousStep.identity =>
                                              ContinuousIdentityForm(
                                                state: state,
                                              ),
                                            ContinuousStep.schedule =>
                                              ContinuousScheduleForm(
                                                state: state,
                                              ),
                                            ContinuousStep.review =>
                                              ContinuousReview(state: state),
                                          },
                                        ],
                                      ),
                                    ),
                                  ),
                          ),
                          if (state.catalogStatus == RequestStatus.success)
                            ContinuousFooter(state: state),
                        ],
                      ),
                      Positioned(
                        left: 16,
                        bottom: 76,
                        child: AbsorbPointer(
                          absorbing:
                              state.submissionStatus == RequestStatus.loading,
                          child: AppAssistantButton(
                            onPressed: cubit.requestUnavailable,
                          ),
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
