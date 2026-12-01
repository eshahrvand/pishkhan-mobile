import 'package:avp_ui/avp_ui.dart';
import 'package:flutter/material.dart';
import 'package:pishkhan_mobile/core/config/constant.dart';
import 'package:pishkhan_mobile/generated/l10n.dart';
import 'package:pishkhan_mobile/shared/widgets/app_bottom_sheet_header.dart';

import '../../../domain/entities/continuous_support.dart';
import '../../request/widgets/loan_value_row.dart';
import '../../deposit_credit/widgets/deposit_credit_labels.dart';
import '../../continuous_support/widgets/continuous_labels.dart';
import 'continuous_credit_value.dart';

class ContinuousPlanDetailsSheet extends StatelessWidget {
  const ContinuousPlanDetailsSheet({super.key, required this.plan});
  final ContinuousPlan plan;
  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        AppBottomSheetHeader(
          title: S.current.continuousDetailsTitle,
          showRightIcon: false,
          onLeftAction: () => Navigator.of(context).pop(),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 20, 20, 32),
          child: Column(
            children: [
              LoanValueRow(
                label: S.current.continuousMyDeposit,
                value: CurrencyFormatter.toPersianDigits(
                  plan.request.source.number,
                ),
                height: 48,
                bordered: false,
                backgroundColor: Colors.transparent,
                padding: EdgeInsets.zero,
                valueFontSize: 12,
              ),
              LoanValueRow(
                label: S.current.depositCreditTypeLabel,
                value: creditDepositTypeLabel(plan.request.source.type),
                height: 48,
                bordered: false,
                backgroundColor: Colors.transparent,
                padding: EdgeInsets.zero,
                valueFontSize: 12,
              ),
              const AvpImage(
                image:
                    '${AppConstants.baseImage}continuous_details_divider.svg',
                width: double.infinity,
                height: .720852,
                fit: BoxFit.fill,
              ),
              LoanValueRow(
                label: S.current.continuousRecipientDepositLabel,
                value: CurrencyFormatter.toPersianDigits(
                  plan.request.recipient.number,
                ),
                height: 48,
                bordered: false,
                backgroundColor: Colors.transparent,
                padding: EdgeInsets.zero,
                valueFontSize: 12,
              ),
              LoanValueRow(
                label: S.current.continuousRecipientNameLabel,
                value: plan.request.recipient.name,
                height: 48,
                bordered: false,
                backgroundColor: Colors.transparent,
                padding: EdgeInsets.zero,
                valueFontSize: 12,
              ),
              const AvpImage(
                image:
                    '${AppConstants.baseImage}continuous_details_divider.svg',
                width: double.infinity,
                height: .720852,
                fit: BoxFit.fill,
              ),
              LoanValueRow(
                label: S.current.continuousCreditPeriod,
                valueContent: ContinuousCreditValue(
                  transfer: plan.request.transfer,
                ),
                height: 48,
                bordered: false,
                backgroundColor: Colors.transparent,
                padding: EdgeInsets.zero,
              ),
              LoanValueRow(
                label: S.current.continuousPeriodLabel,
                value: continuousInterval(plan.request.schedule.intervalDays),
                height: 48,
                bordered: false,
                backgroundColor: Colors.transparent,
                padding: EdgeInsets.zero,
                valueFontSize: 12,
              ),
              const AvpImage(
                image:
                    '${AppConstants.baseImage}continuous_details_divider.svg',
                width: double.infinity,
                height: .720852,
                fit: BoxFit.fill,
              ),
              LoanValueRow(
                label: S.current.continuousCountLabel,
                value: CurrencyFormatter.toPersianDigits(
                  '${plan.request.schedule.count}',
                ),
                height: 48,
                bordered: false,
                backgroundColor: Colors.transparent,
                padding: EdgeInsets.zero,
                valueFontSize: 12,
              ),
              const AvpImage(
                image:
                    '${AppConstants.baseImage}continuous_details_divider.svg',
                width: double.infinity,
                height: .720852,
                fit: BoxFit.fill,
              ),
              LoanValueRow(
                label: S.current.continuousStartLabel,
                value: continuousDateTime(plan.request.schedule.startsAt),
                height: 48,
                bordered: false,
                backgroundColor: Colors.transparent,
                padding: EdgeInsets.zero,
                valueFontSize: 12,
              ),
              const AvpImage(
                image:
                    '${AppConstants.baseImage}continuous_details_divider.svg',
                width: double.infinity,
                height: .720852,
                fit: BoxFit.fill,
              ),
              LoanValueRow(
                label: S.current.continuousEndLabel,
                value: continuousDateTime(plan.request.schedule.endsAt),
                height: 48,
                bordered: false,
                backgroundColor: Colors.transparent,
                padding: EdgeInsets.zero,
                valueFontSize: 12,
              ),
            ],
          ),
        ),
        if (plan.canCancel)
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
            child: Row(
              children: [
                Expanded(
                  child: AppButton(
                    label: S.current.backLabel,
                    size: AppButtonSize.lg,
                    horizontalPadding: 8,
                    constrainLabel: true,
                    variant: AppButtonVariant.secondaryGray,
                    onPressed: () => Navigator.of(context).pop(),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: AppButton(
                    label: S.current.continuousCancelPlan,
                    size: AppButtonSize.lg,
                    horizontalPadding: 8,
                    constrainLabel: true,
                    isDestructive: true,
                    onPressed: () => Navigator.of(context).pop(true),
                  ),
                ),
              ],
            ),
          ),
      ],
    );
  }
}
