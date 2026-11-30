import 'package:avp_ui/avp_ui.dart';
import 'package:flutter/material.dart';
import 'package:pishkhan_mobile/core/config/constant.dart';
import 'package:pishkhan_mobile/generated/l10n.dart';
import 'package:pishkhan_mobile/shared/widgets/app_bottom_sheet_header.dart';

import '../../../domain/entities/deposit_credit.dart';
import '../../request/widgets/loan_money.dart';
import '../../shared/widgets/loan_selection_card.dart';
import 'deposit_credit_labels.dart';

class DepositCreditSourcesSheet extends StatelessWidget {
  const DepositCreditSourcesSheet({super.key, required this.allocations});
  final List<DepositCreditAllocation> allocations;
  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        AppBottomSheetHeader(
          title: S.current.depositCreditSourceDetails,
          titleStyle: AppTypography.bodySmall.copyWith(
            fontWeight: FontWeight.w600,
            letterSpacing: 0,
          ),
          showRightIcon: false,
          onLeftAction: () => Navigator.of(context, rootNavigator: true).pop(),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 20, 20, 32),
          child: Column(
            children: [
              for (var index = 0; index < allocations.length; index++) ...[
                LoanSelectionCard(
                  title: allocations[index].deposit.number,
                  titleStyle: AppTypography.bodyMedium.copyWith(
                    fontWeight: FontWeight.w400,
                    letterSpacing: 0,
                  ),
                  dividerSpacing: 12,
                  dividerLayoutHeight: 0,
                  selected: false,
                  borderRadius: BorderRadius.circular(12),
                  leadingIcon: const AvpImage(
                    image:
                        '${AppConstants.baseImage}deposit_credit_deposit.svg',
                    width: 18,
                    height: 18,
                  ),
                  trailingAction: AppBadge(
                    label: creditDepositTypeLabel(
                      allocations[index].deposit.type,
                    ),
                    color: AppBadgeColor.primary,
                    background: AppBadgeBackground.outlined,
                    corner: AppBadgeCorner.rounded,
                  ),
                  onDetails: () {},
                  child: Row(
                    children: [
                      Expanded(
                        child: Text(
                          S.current.depositCreditTransferredAmount,
                          style: AppTypography.bodySmall,
                        ),
                      ),
                      LoanMoney(
                        amountRial: allocations[index].amountRial,
                        fontSize: 12,
                        color: context.colors.primary,
                        fontWeight: FontWeight.w500,
                        unitSize: 18,
                      ),
                    ],
                  ),
                ),
                if (index < allocations.length - 1) const SizedBox(height: 12),
              ],
            ],
          ),
        ),
      ],
    );
  }
}
