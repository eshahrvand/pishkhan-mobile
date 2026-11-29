import '../../shared/widgets/loan_selection_card.dart';

import 'package:pishkhan_mobile/features/loans/domain/entities/loan_details.dart';
import 'package:avp_ui/avp_ui.dart';
import 'package:flutter/material.dart';
import 'package:pishkhan_mobile/generated/l10n.dart';

import '../../request/widgets/loan_money.dart';
import '../../request/widgets/loan_radio_choice.dart';
import '../../request/widgets/loan_value_row.dart';

class LoanDeferralCard extends StatelessWidget {
  const LoanDeferralCard({
    super.key,
    required this.loan,
    required this.selected,
    required this.onSelected,
    required this.onDetails,
  });
  final LoanDetails loan;
  final bool selected;
  final VoidCallback onSelected;
  final VoidCallback onDetails;
  @override
  Widget build(BuildContext context) {
    return LoanSelectionCard(
      loanNumber: loan.number,
      selected: selected,
      onSelected: onSelected,
      onDetails: onDetails,
      selection: LoanRadioChoice(
        label: '',
        selected: selected,
        onPressed: onSelected,
      ),
      child: Column(
        children: [
          LoanValueRow(
            label: S.current.loanDeferralTotal,
            bordered: false,
            height: 22,
            padding: EdgeInsets.zero,
            labelStyle: AppTypography.bodySmall.copyWith(
              fontSize: 10,
              color: context.colors.textSecondary,
            ),
            valueContent: LoanMoney(
              amountRial: loan.totalRial,
              fontSize: 12,
              unitSize: 20,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 8),
          LoanValueRow(
            label: S.current.loanDeferralRemaining,
            bordered: false,
            height: 22,
            padding: EdgeInsets.zero,
            labelStyle: AppTypography.bodySmall.copyWith(
              fontSize: 10,
              color: context.colors.textSecondary,
            ),
            valueContent: LoanMoney(
              amountRial: loan.remainingRial,
              fontSize: 12,
              unitSize: 20,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}
