import 'package:avp_ui/avp_ui.dart';
import 'package:flutter/material.dart';
import 'package:pishkhan_mobile/core/config/constant.dart';
import 'package:pishkhan_mobile/generated/l10n.dart';
import 'package:pishkhan_mobile/shared/widgets/app_request_report_card_detail_row.dart';

import '../../../domain/entities/installment_debit.dart';
import '../../shared/widgets/loan_selection_card.dart';
import 'debit_labels.dart';

class DebitPayerCard extends StatelessWidget {
  const DebitPayerCard({
    super.key,
    required this.view,
    required this.loan,
    this.editing = false,
    this.dragHandle,
    this.onDelete,
    this.borderRadius,
    this.fixedDivider = false,
  });
  final DebitPayerView view;
  final DebitLoan loan;
  final bool editing;
  final Widget? dragHandle;
  final VoidCallback? onDelete;
  final BorderRadius? borderRadius;
  final bool fixedDivider;
  @override
  Widget build(BuildContext context) {
    return LoanSelectionCard(
      title: view.payer.name,
      titleDirection: TextDirection.rtl,
      leadingIcon: null,
      titleStyle: AppTypography.bodySmall.copyWith(
        fontWeight: FontWeight.w500,
        letterSpacing: 0,
      ),
      leadingContent: editing
          ? dragHandle
          : view.pendingRemoval
          ? const AvpImage(
              image: '${AppConstants.baseImage}installment_pending.svg',
              width: 22,
              height: 22,
            )
          : Container(
              width: 22,
              height: 22,
              decoration: BoxDecoration(
                color: context.colors.primary,
                borderRadius: BorderRadius.circular(4),
              ),
              alignment: Alignment.center,
              child: Text(
                CurrencyFormatter.toPersianDigits('${view.priority}'),
                style: AppTypography.bodyMedium.copyWith(
                  color: Colors.white,
                  fontWeight: FontWeight.w500,
                  letterSpacing: 0,
                ),
              ),
            ),
      selected: !loan.isMine && view.payer.isMine && !view.pendingRemoval,
      borderColor: editing && !view.canMove ? Colors.transparent : null,
      borderRadius: borderRadius ?? BorderRadius.circular(12),
      contentPadding: EdgeInsets.symmetric(
        horizontal: 16,
        vertical: editing && !view.canMove ? 8 : 12,
      ),
      dividerAsset: editing
          ? '${AppConstants.baseImage}installment_edit_divider.png'
          : '${AppConstants.baseImage}installment_divider.png',
      dividerFit: BoxFit.fill,
      dividerPaintHeight: .5,
      dividerLayoutHeight: 0,
      showDivider: !editing || view.canMove,
      trailingAction: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (view.pendingRemoval)
            AppBadge(
              label: S.current.debitPendingRemoval,
              color: AppBadgeColor.warning,
              background: AppBadgeBackground.outlined,
              corner: AppBadgeCorner.rounded,
            )
          else if (view.payer.isMine)
            AppBadge(
              label: S.current.debitYourDeposit,
              color: AppBadgeColor.primary,
              background: AppBadgeBackground.outlined,
              corner: AppBadgeCorner.rounded,
            )
          else if (!loan.isMine && view.payer.isBorrower)
            AppBadge(
              label: S.current.debitBorrowerBadge,
              color: AppBadgeColor.gray,
              background: AppBadgeBackground.outlined,
              corner: AppBadgeCorner.rounded,
            ),
        ],
      ),
      trailingContent: editing && (loan.isMine || view.canRemove)
          ? Container(
              width: 22,
              height: 22,
              decoration: BoxDecoration(
                color: AppPalette.gray50,
                borderRadius: BorderRadius.circular(4),
              ),
              child: AppButton(
                variant: AppButtonVariant.text,
                horizontalPadding: 0,
                tooltip: S.current.debitDeleteTitle,
                isActive: view.canRemove,
                onPressed: onDelete,
                icon: AvpImage(
                  image: view.canRemove
                      ? '${AppConstants.baseImage}installment_trash.svg'
                      : '${AppConstants.baseImage}installment_trash_disabled.svg',
                  width: 16,
                  height: 16,
                ),
              ),
            )
          : null,
      onDetails: () {},
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          for (var index = 0; index < view.payer.deposits.length; index++) ...[
            AppRequestReportCardDetailRow(
              label: debitPayerDepositLabel(loan, view.payer, index),
              value: CurrencyFormatter.toPersianDigits(
                view.payer.deposits[index].number,
              ),
            ),
            if (index < view.payer.deposits.length - 1)
              const SizedBox(height: 8),
          ],
          if (fixedDivider) ...[
            const SizedBox(height: 8),
            Divider(height: .5, color: context.colors.borderSubtle),
          ],
        ],
      ),
    );
  }
}
