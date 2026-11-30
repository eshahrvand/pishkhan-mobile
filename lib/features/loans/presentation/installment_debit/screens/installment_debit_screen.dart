import 'package:avp_ui/avp_ui.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pishkhan_mobile/core/config/constant.dart';
import 'package:pishkhan_mobile/core/enums/request_status.dart';
import 'package:pishkhan_mobile/generated/l10n.dart';
import 'package:pishkhan_mobile/shared/widgets/app_top_bar.dart';
import 'package:pishkhan_mobile/shared/widgets/app_assistant_button.dart';

import '../../../domain/entities/installment_debit.dart';
import '../../shared/widgets/loan_service_tab_button.dart';
import '../cubit/installment_debit_cubit.dart';
import '../widgets/debit_labels.dart';
import '../widgets/debit_interaction_listener.dart';
import '../widgets/debit_overview_content.dart';
import '../widgets/debit_details_content.dart';
import '../widgets/debit_edit_content.dart';
import '../widgets/debit_add_content.dart';
import '../widgets/debit_footer.dart';

class InstallmentDebitScreen extends StatefulWidget {
  const InstallmentDebitScreen({super.key});
  @override
  State<InstallmentDebitScreen> createState() => _InstallmentDebitScreenState();
}

class _InstallmentDebitScreenState extends State<InstallmentDebitScreen> {
  final _controller = ScrollController();
  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _synchronizeScroll(BuildContext context, InstallmentDebitState state) {
    FocusManager.instance.primaryFocus?.unfocus();
    if (_controller.hasClients) {
      _controller.jumpTo(0);
    }
  }

  void _showFailure(BuildContext context, InstallmentDebitState state) {
    avpSnackBar(
      context: context,
      type: AvpSnackBarType.error,
      message: state.message!,
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => InstallmentDebitCubit()..fetchCatalog(),
      child: MultiBlocListener(
        listeners: [
          const DebitInteractionListener(),
          BlocListener<InstallmentDebitCubit, InstallmentDebitState>(
            listenWhen: (previous, current) =>
                previous.step != current.step || previous.tab != current.tab,
            listener: _synchronizeScroll,
          ),
          BlocListener<InstallmentDebitCubit, InstallmentDebitState>(
            listenWhen: (previous, current) =>
                previous.catalogStatus != current.catalogStatus &&
                current.catalogStatus == RequestStatus.failure,
            listener: _showFailure,
          ),
          BlocListener<InstallmentDebitCubit, InstallmentDebitState>(
            listenWhen: (previous, current) =>
                previous.inquiryStatus != current.inquiryStatus &&
                current.inquiryStatus == RequestStatus.failure,
            listener: _showFailure,
          ),
          BlocListener<InstallmentDebitCubit, InstallmentDebitState>(
            listenWhen: (previous, current) =>
                previous.priorityStatus != current.priorityStatus &&
                current.priorityStatus == RequestStatus.failure,
            listener: _showFailure,
          ),
          BlocListener<InstallmentDebitCubit, InstallmentDebitState>(
            listenWhen: (previous, current) =>
                previous.backingStatus != current.backingStatus &&
                current.backingStatus == RequestStatus.failure,
            listener: _showFailure,
          ),
        ],
        child: BlocBuilder<InstallmentDebitCubit, InstallmentDebitState>(
          builder: (context, state) {
            final cubit = context.read<InstallmentDebitCubit>();
            return PopScope(
              canPop: state.effect == DebitEffect.back,
              onPopInvokedWithResult: (didPop, result) {
                if (!didPop &&
                    state.catalogStatus != RequestStatus.loading &&
                    state.inquiryStatus != RequestStatus.loading &&
                    state.priorityStatus != RequestStatus.loading &&
                    state.backingStatus != RequestStatus.loading) {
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
                            title: debitScreenTitle(state),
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
                                state.inquiryStatus != RequestStatus.loading &&
                                state.priorityStatus != RequestStatus.loading &&
                                state.backingStatus != RequestStatus.loading,
                          ),
                          if (state.step == DebitStep.overview)
                            Padding(
                              padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
                              child: Row(
                                children: [
                                  Expanded(
                                    child: LoanServiceTabButton(
                                      label: S.current.debitMyLoansTab,
                                      selected: state.tab == DebitTab.myLoans,
                                      labelStyle: AppTypography.bodySmall
                                          .copyWith(
                                            fontWeight: FontWeight.w600,
                                            letterSpacing: 0,
                                          ),
                                      enabled:
                                          state.catalogStatus ==
                                          RequestStatus.success,
                                      inactiveBorderWidth: 1,
                                      onPressed: () =>
                                          cubit.selectTab(DebitTab.myLoans),
                                    ),
                                  ),
                                  Expanded(
                                    child: LoanServiceTabButton(
                                      label: S.current.debitOthersTab,
                                      selected:
                                          state.tab == DebitTab.othersLoans,
                                      labelStyle: AppTypography.bodySmall
                                          .copyWith(
                                            fontWeight: FontWeight.w600,
                                            letterSpacing: 0,
                                          ),
                                      enabled:
                                          state.catalogStatus ==
                                          RequestStatus.success,
                                      inactiveBorderWidth: 1,
                                      onPressed: () =>
                                          cubit.selectTab(DebitTab.othersLoans),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          Expanded(
                            child: AbsorbPointer(
                              absorbing:
                                  state.catalogStatus ==
                                      RequestStatus.loading ||
                                  state.priorityStatus ==
                                      RequestStatus.loading ||
                                  state.backingStatus == RequestStatus.loading,
                              child: switch (state.step) {
                                DebitStep.overview => DebitOverviewContent(
                                  state: state,
                                  controller: _controller,
                                ),
                                DebitStep.details => DebitDetailsContent(
                                  state: state,
                                  controller: _controller,
                                ),
                                DebitStep.edit => DebitEditContent(
                                  state: state,
                                  controller: _controller,
                                ),
                                DebitStep.add => DebitAddContent(
                                  state: state,
                                  controller: _controller,
                                ),
                              },
                            ),
                          ),
                          if (state.step != DebitStep.overview ||
                              state.tab == DebitTab.othersLoans)
                            DebitFooter(state: state),
                        ],
                      ),
                      Positioned(
                        left: 16,
                        bottom:
                            state.step == DebitStep.overview &&
                                state.tab == DebitTab.myLoans
                            ? 16
                            : 76,
                        child: AbsorbPointer(
                          absorbing:
                              state.inquiryStatus == RequestStatus.loading ||
                              state.priorityStatus == RequestStatus.loading ||
                              state.backingStatus == RequestStatus.loading,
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
