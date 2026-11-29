import 'package:avp_ui/avp_ui.dart';
import 'package:flutter/material.dart';
import 'package:pishkhan_mobile/generated/l10n.dart';

import '../../../domain/entities/loan_correction.dart';
import '../../request/widgets/loan_money.dart';
import '../../request/widgets/loan_value_row.dart';
import '../../shared/widgets/loan_selection_card.dart';

class LoanCorrectionCard extends StatelessWidget {
  const LoanCorrectionCard({
    super.key,
    required this.payment,
    required this.selected,
    required this.onSelected,
    required this.onDetails,
  });
  final CorrectablePayment payment;
  final bool selected;
  final VoidCallback onSelected;
  final VoidCallback onDetails;
  @override
  Widget build(BuildContext context) {
    return LoanSelectionCard(
      loanNumber: payment.loan.number,
      selected: selected,
      selection: AppCheckbox(
        value: selected,
        size: AppCheckboxSize.md,
        onChanged: (_) => onSelected(),
      ),
      onSelected: onSelected,
      onDetails: onDetails,
      child: Column(
        children: [
          LoanValueRow(
            label: S.current.loanCorrectionDeposit,
            value: payment.depositNumber,
            valueDirection: TextDirection.ltr,
            valueFontSize: 12,
            valueFontWeight: FontWeight.w700,
            bordered: false,
            height: 22,
            padding: EdgeInsets.zero,
            labelStyle: AppTypography.bodySmall.copyWith(
              fontSize: 10,
              color: context.colors.textSecondary,
            ),
          ),
          const SizedBox(height: 8),
          LoanValueRow(
            label: S.current.loanCorrectionAmount,
            valueContent: LoanMoney(
              amountRial: payment.amountRial,
              fontSize: 12,
              unitSize: 20,
              fontWeight: FontWeight.w700,
            ),
            bordered: false,
            height: 22,
            padding: EdgeInsets.zero,
            labelStyle: AppTypography.bodySmall.copyWith(
              fontSize: 10,
              color: context.colors.textSecondary,
            ),
          ),
          const SizedBox(height: 8),
          LoanValueRow(
            label: S.current.loanCorrectionDate,
            value: JalaliDateFormatter.format(payment.paidAt),
            valueDirection: TextDirection.ltr,
            valueFontSize: 12,
            valueFontWeight: FontWeight.w700,
            bordered: false,
            height: 22,
            padding: EdgeInsets.zero,
            labelStyle: AppTypography.bodySmall.copyWith(
              fontSize: 10,
              color: context.colors.textSecondary,
            ),
          ),
        ],
      ),
    );
  }
}
