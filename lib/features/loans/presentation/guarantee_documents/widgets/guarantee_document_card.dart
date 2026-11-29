import 'package:avp_ui/avp_ui.dart';
import 'package:flutter/material.dart';
import 'package:pishkhan_mobile/core/config/constant.dart';
import 'package:pishkhan_mobile/generated/l10n.dart';

import '../../../domain/entities/guarantee_document.dart';
import '../../shared/widgets/loan_selection_card.dart';
import '../../request/widgets/loan_value_row.dart';
import 'guarantee_document_labels.dart';

class GuaranteeDocumentCard extends StatelessWidget {
  const GuaranteeDocumentCard({
    super.key,
    required this.document,
    required this.onDetails,
    this.selected = false,
    this.selectable = false,
    this.showStatus = false,
    this.onSelected,
    this.onEdit,
  });
  final GuaranteeDocument document;
  final bool selected;
  final bool selectable;
  final bool showStatus;
  final VoidCallback? onSelected;
  final VoidCallback onDetails;
  final VoidCallback? onEdit;
  @override
  Widget build(BuildContext context) {
    return LoanSelectionCard(
      title: guaranteeTypeLabel(document.type),
      titleDirection: TextDirection.rtl,
      leadingIcon: null,
      selected: selected,
      onSelected: selectable ? onSelected : null,
      onDetails: onDetails,
      borderRadius: BorderRadius.circular(12),
      dividerAsset: selectable
          ? '${AppConstants.baseImage}loan_deferral_divider.svg'
          : onEdit != null
          ? '${AppConstants.baseImage}loan_guarantee_manual_divider.svg'
          : '${AppConstants.baseImage}loan_guarantee_history_divider.svg',
      selection: selectable
          ? AppCheckbox(
              value: selected,
              size: AppCheckboxSize.md,
              onChanged: (_) => onSelected!(),
            )
          : null,
      trailingAction: onEdit == null
          ? null
          : SizedBox.square(
              dimension: 20,
              child: AppButton(
                onPressed: onEdit,
                variant: AppButtonVariant.text,
                horizontalPadding: 0,
                tooltip: S.current.guaranteeEdit,
                icon: const AvpImage(
                  image: '${AppConstants.baseImage}loan_guarantee_edit.svg',
                  width: 20,
                  height: 20,
                ),
              ),
            ),
      child: Column(
        children: [
          ConstrainedBox(
            constraints: const BoxConstraints(minHeight: 22),
            child: LoanValueRow(
              label: S.current.guaranteeIdentifier,
              bordered: false,
              padding: EdgeInsets.zero,
              labelStyle: AppTypography.bodySmall.copyWith(
                fontSize: 10,
                color: context.colors.textSecondary,
              ),
              valueContent: FittedBox(
                fit: BoxFit.scaleDown,
                child: Text(
                  document.identifier,
                  textDirection: TextDirection.ltr,
                  style: AppTypography.bodySmall.copyWith(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    letterSpacing: 0,
                  ),
                ),
              ),
            ),
          ),
          if (showStatus && document.loanNumber != null) ...[
            const SizedBox(height: 8),
            LoanValueRow(
              label: S.current.guaranteeLoanNumber,
              value: document.loanNumber!,
              valueDirection: TextDirection.ltr,
              valueFontSize: 12,
              height: 22,
              bordered: false,
              padding: EdgeInsets.zero,
              labelStyle: AppTypography.bodySmall.copyWith(
                fontSize: 10,
                color: context.colors.textSecondary,
              ),
            ),
          ],
          if (showStatus) ...[
            const SizedBox(height: 8),
            LoanValueRow(
              label: S.current.guaranteeStatus,
              height: 22,
              bordered: false,
              padding: EdgeInsets.zero,
              labelStyle: AppTypography.bodySmall.copyWith(
                fontSize: 10,
                color: context.colors.textSecondary,
              ),
              valueContent: AppBadge(
                label: guaranteeStatusLabel(document.status),
                color: guaranteeStatusColor(document.status),
                corner: AppBadgeCorner.rounded,
                background: AppBadgeBackground.outlined,
              ),
            ),
          ],
        ],
      ),
    );
  }
}
