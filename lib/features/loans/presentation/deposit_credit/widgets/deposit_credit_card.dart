import 'package:avp_ui/avp_ui.dart';
import 'package:flutter/material.dart';
import 'package:pishkhan_mobile/core/config/constant.dart';
import 'package:pishkhan_mobile/generated/l10n.dart';

import '../../../domain/entities/deposit_credit.dart';
import '../../request/widgets/loan_money.dart';
import '../../request/widgets/loan_radio_choice.dart';
import '../../shared/widgets/loan_selection_card.dart';
import '../../shared/widgets/loan_credit_amount_controls.dart';
import 'deposit_credit_labels.dart';

class DepositCreditCard extends StatelessWidget {
  const DepositCreditCard({
    super.key,
    required this.deposit,
    required this.selected,
    required this.onSelected,
    this.multiple = false,
    this.allocation,
    this.minimumRial = 1000000,
    this.onAmountChanged,
  });
  final CreditDeposit deposit;
  final bool selected;
  final VoidCallback onSelected;
  final bool multiple;
  final DepositCreditAllocation? allocation;
  final int minimumRial;
  final ValueChanged<double>? onAmountChanged;
  @override
  Widget build(BuildContext context) {
    return LoanSelectionCard(
      title: deposit.number,
      selected: selected,
      leadingIcon: null,
      onSelected: onSelected,
      onDetails: onSelected,
      selection: multiple
          ? AppCheckbox(
              value: selected,
              size: AppCheckboxSize.md,
              onChanged: (_) => onSelected(),
            )
          : LoanRadioChoice(
              label: '',
              selected: selected,
              onPressed: onSelected,
            ),
      trailingAction: AppBadge(
        label: creditDepositTypeLabel(deposit.type),
        color: AppBadgeColor.primary,
        background: AppBadgeBackground.outlined,
        corner: AppBadgeCorner.rounded,
      ),
      showDivider: allocation == null,
      dividerLayoutHeight: 0,
      expandedContent: allocation == null
          ? null
          : Column(
              children: [
                const AvpImage(
                  image:
                      '${AppConstants.baseImage}deposit_credit_card_divider.svg',
                  width: double.infinity,
                  height: 1,
                  fit: BoxFit.fill,
                ),
                const SizedBox(height: 16),
                LoanCreditAmountControls(
                  amountRial: allocation!.amountRial,
                  position: allocation!.position,
                  millionTomans: allocation!.millionTomans,
                  maximumRial: allocation!.deposit.creditRial,
                  minimumRial: minimumRial,
                  onChanged: onAmountChanged!,
                ),
              ],
            ),
      child: allocation == null
          ? Row(
              children: [
                Expanded(
                  child: Text(
                    S.current.depositCreditBalance,
                    style: AppTypography.bodySmall.copyWith(
                      color: context.colors.textSecondary,
                      fontWeight: FontWeight.w400,
                      letterSpacing: 0,
                    ),
                  ),
                ),
                LoanMoney(
                  amountRial: deposit.creditRial,
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                  unitSize: 18,
                ),
              ],
            )
          : const SizedBox.shrink(),
    );
  }
}
