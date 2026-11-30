import 'package:avp_ui/avp_ui.dart';
import 'package:flutter/material.dart';
import 'package:pishkhan_mobile/core/config/constant.dart';
import 'package:pishkhan_mobile/generated/l10n.dart';

import '../../../domain/entities/supporter.dart';
import '../../shared/widgets/loan_selection_card.dart';
import '../../request/widgets/loan_money.dart';
import '../../request/widgets/loan_value_row.dart';

class SupporterRecipientCard extends StatelessWidget {
  const SupporterRecipientCard({
    super.key,
    required this.recipient,
    this.onEdit,
    this.onDelete,
  });
  final SupporterRecipient recipient;
  final VoidCallback? onEdit;
  final VoidCallback? onDelete;
  @override
  Widget build(BuildContext context) {
    return LoanSelectionCard(
      title: recipient.identity.name,
      titleDirection: TextDirection.rtl,
      selected: false,
      leadingIcon: null,
      borderRadius: BorderRadius.circular(12),
      dividerSpacing: 12,
      dividerAsset: '${AppConstants.baseImage}supporter_card_divider.svg',
      dividerLayoutHeight: 0,
      onDetails: () {},
      trailingAction: onEdit == null && onDelete == null
          ? const SizedBox.shrink()
          : Row(
              mainAxisSize: MainAxisSize.min,
              textDirection: TextDirection.ltr,
              children: [
                if (onEdit != null)
                  SizedBox.square(
                    dimension: 20,
                    child: AppButton(
                      variant: AppButtonVariant.text,
                      horizontalPadding: 0,
                      tooltip: S.current.supporterEdit,
                      onPressed: onEdit,
                      icon: const AvpImage(
                        image: '${AppConstants.baseImage}supporter_edit.svg',
                        width: 20,
                        height: 20,
                      ),
                    ),
                  ),
                if (onEdit != null && onDelete != null)
                  const SizedBox(width: 12),
                if (onDelete != null)
                  SizedBox.square(
                    dimension: 20,
                    child: AppButton(
                      variant: AppButtonVariant.text,
                      horizontalPadding: 0,
                      tooltip: S.current.supporterDelete,
                      onPressed: onDelete,
                      icon: const AvpImage(
                        image: '${AppConstants.baseImage}supporter_trash.svg',
                        width: 20,
                        height: 20,
                      ),
                    ),
                  ),
              ],
            ),
      child: Column(
        children: [
          LoanValueRow(
            label: S.current.supporterNationalId,
            value: recipient.identity.nationalId,
            valueDirection: TextDirection.ltr,
            bordered: false,
            valueFontSize: 12,
            padding: const EdgeInsets.symmetric(vertical: 4),
          ),
          LoanValueRow(
            label: S.current.supporterAccount,
            value: recipient.identity.depositNumber,
            valueDirection: TextDirection.ltr,
            bordered: false,
            valueFontSize: 12,
            padding: const EdgeInsets.symmetric(vertical: 4),
          ),
          const SizedBox(height: 8),
          const AvpImage(
            image: '${AppConstants.baseImage}supporter_card_dashed_divider.svg',
            width: double.infinity,
            height: 1,
          ),
          const SizedBox(height: 8),
          LoanValueRow(
            label: S.current.supporterAmount,
            bordered: false,
            padding: const EdgeInsets.symmetric(vertical: 4),
            valueContent: LoanMoney(
              amountRial: recipient.amountRial,
              fontSize: 12,
              unitSize: 18,
            ),
          ),
          LoanValueRow(
            label: S.current.supporterDuration,
            valueContent: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  '${recipient.months}',
                  style: AppTypography.bodySmall.copyWith(
                    color: context.colors.primary,
                    fontWeight: FontWeight.w500,
                    letterSpacing: 0,
                  ),
                ),
                const SizedBox(width: 2),
                const AvpImage(
                  image: '${AppConstants.baseImage}loan_request_month_unit.svg',
                  width: 18,
                  height: 18,
                  color: AppPalette.gray700,
                ),
              ],
            ),
            bordered: false,
            valueFontSize: 12,
            padding: const EdgeInsets.symmetric(vertical: 4),
          ),
        ],
      ),
    );
  }
}
