import 'package:avp_ui/avp_ui.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pishkhan_mobile/generated/l10n.dart';

import '../../../domain/entities/supporter.dart';
import '../../request/widgets/loan_radio_choice.dart';
import '../../request/widgets/loan_money.dart';
import '../../request/widgets/loan_value_row.dart';
import '../../shared/widgets/loan_credit_amount_controls.dart';
import '../cubit/supporter_cubit.dart';
import 'supporter_duration_control.dart';

/// Verified identity and allocation controls share the same draft when editing.
class SupporterAllocationEditor extends StatelessWidget {
  const SupporterAllocationEditor({super.key, required this.state});
  final SupporterState state;
  @override
  Widget build(BuildContext context) {
    final cubit = context.read<SupporterCubit>();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        LoanValueRow(
          label: S.current.supporterOwner,
          value: state.verifiedIdentity!.name,
          bordered: false,
          backgroundColor: Colors.transparent,
          valueFontSize: 12,
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
        ),
        LoanValueRow(
          label: S.current.supporterNationalId,
          value: state.verifiedIdentity!.nationalId,
          valueDirection: TextDirection.ltr,
          bordered: false,
          backgroundColor: Colors.transparent,
          valueFontSize: 12,
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
        ),
        LoanValueRow(
          label: S.current.supporterAccount,
          value: state.verifiedIdentity!.depositNumber,
          valueDirection: TextDirection.ltr,
          bordered: false,
          backgroundColor: Colors.transparent,
          valueFontSize: 12,
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
        ),
        const SizedBox(height: 12),
        Divider(height: 1, color: context.colors.borderSubtle),
        const SizedBox(height: 12),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
          decoration: BoxDecoration(
            color: context.colors.surface,
            borderRadius: AppRadius.borderSm,
          ),
          child: Wrap(
            alignment: WrapAlignment.spaceBetween,
            spacing: 16,
            runSpacing: 12,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              Text(
                S.current.supporterTransferType,
                style: AppTypography.bodySmall,
              ),
              LoanRadioChoice(
                label: S.current.supporterSpecified,
                selected: state.transferMode == SupporterTransferMode.amount,
                labelStyle: AppTypography.bodySmall.copyWith(
                  fontWeight: FontWeight.w500,
                  letterSpacing: 0,
                ),
                onPressed: () =>
                    cubit.selectTransferMode(SupporterTransferMode.amount),
              ),
              LoanRadioChoice(
                label: S.current.supporterAll,
                selected: state.transferMode == SupporterTransferMode.all,
                labelStyle: AppTypography.bodySmall.copyWith(
                  fontWeight: FontWeight.w500,
                  letterSpacing: 0,
                ),
                onPressed: () =>
                    cubit.selectTransferMode(SupporterTransferMode.all),
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        if (state.transferMode == SupporterTransferMode.amount) ...[
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: context.colors.surface,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                LoanCreditAmountControls(
                  label: S.current.supporterAmount,
                  amountRial: state.editorAmountRial,
                  position: state.editorAmountPosition,
                  millionTomans: state.editorMillionTomans,
                  maximumRial: state.editorAvailableRial,
                  minimumRial: state.catalog!.minimumRial,
                  sliderSpacing: 12,
                  sliderHorizontalPadding: 12,
                  labelSpacing: 2,
                  onChanged: cubit.updateAmount,
                ),
                const SizedBox(height: 12),
                Divider(height: 1, color: context.colors.borderSubtle),
                const SizedBox(height: 12),
                SupporterDurationControl(
                  months: state.editorMonths,
                  position: state.editorMonthsPosition,
                  minimum: state.catalog!.minimumMonths,
                  maximum: state.catalog!.maximumMonths,
                  onChanged: cubit.updateMonths,
                ),
              ],
            ),
          ),
        ] else
          LoanValueRow(
            label: S.current.supporterTenMonthCredit,
            bordered: false,
            height: 44,
            valueContent: LoanMoney(
              amountRial: state.editorAmountRial,
              fontSize: 12,
              unitSize: 18,
            ),
          ),
      ],
    );
  }
}
