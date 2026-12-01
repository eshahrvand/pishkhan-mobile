import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pishkhan_mobile/core/enums/request_status.dart';
import 'package:pishkhan_mobile/generated/l10n.dart';
import 'package:pishkhan_mobile/shared/widgets/app_decision_sheet.dart';

import '../cubit/continuous_support_reports_cubit.dart';
import 'continuous_report_labels.dart';

/// Two authored confirmations keep the independent operation callbacks visible.
class ContinuousOccurrenceCancellationSheet extends StatelessWidget {
  const ContinuousOccurrenceCancellationSheet({super.key});
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<
      ContinuousSupportReportsCubit,
      ContinuousSupportReportsState
    >(
      builder: (context, state) {
        return PopScope(
          canPop: state.occurrenceStatus != RequestStatus.loading,
          child: AppDecisionSheet(
            title: S.current.continuousCancelOne,
            message: continuousCancelOccurrenceMessage(
              state.selectedPlan!,
              state.selectedOccurrence!,
            ),
            confirmLabel: S.current.continuousCancelOneConfirm,
            cancelLabel: S.current.supporterCancel,
            onConfirm: context
                .read<ContinuousSupportReportsCubit>()
                .submitOccurrenceCancellation,
            isLoading: state.occurrenceStatus == RequestStatus.loading,
            isConfirmActive: state.canConfirmOccurrence,
            isCancelActive: state.occurrenceStatus != RequestStatus.loading,
          ),
        );
      },
    );
  }
}

class ContinuousPlanCancellationSheet extends StatelessWidget {
  const ContinuousPlanCancellationSheet({super.key});
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<
      ContinuousSupportReportsCubit,
      ContinuousSupportReportsState
    >(
      builder: (context, state) {
        return PopScope(
          canPop: state.planStatus != RequestStatus.loading,
          child: AppDecisionSheet(
            title: S.current.continuousCancelPlanTitle,
            message: continuousCancelPlanMessage(state.selectedPlan!),
            confirmLabel: S.current.continuousCancelPlanConfirm,
            cancelLabel: S.current.supporterCancel,
            onConfirm: context
                .read<ContinuousSupportReportsCubit>()
                .submitPlanCancellation,
            isLoading: state.planStatus == RequestStatus.loading,
            isConfirmActive: state.canConfirmPlan,
            isCancelActive: state.planStatus != RequestStatus.loading,
          ),
        );
      },
    );
  }
}
