import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pishkhan_mobile/core/enums/request_status.dart';
import 'package:pishkhan_mobile/generated/l10n.dart';
import 'package:pishkhan_mobile/shared/widgets/app_decision_sheet.dart';

import '../cubit/support_reports_cubit.dart';
import 'support_report_labels.dart';

class SupportReportReturnSheet extends StatelessWidget {
  const SupportReportReturnSheet({super.key});
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SupportReportsCubit, SupportReportsState>(
      builder: (context, state) {
        return PopScope(
          canPop: state.returnStatus != RequestStatus.loading,
          child: AppDecisionSheet(
            title: S.current.supportReportsReturnTitle,
            message: supportReturnMessage(state.selectedReport!),
            confirmLabel: S.current.supportReportsConfirmReturn,
            cancelLabel: S.current.supporterCancel,
            confirmFlex: 187,
            cancelFlex: 136,
            buttonHorizontalPadding: 8,
            isLoading: state.returnStatus == RequestStatus.loading,
            isConfirmActive: state.canConfirmReturn,
            isCancelActive: state.returnStatus != RequestStatus.loading,
            onConfirm: context.read<SupportReportsCubit>().submitReturn,
          ),
        );
      },
    );
  }
}
