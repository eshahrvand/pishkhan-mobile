import 'package:avp_ui/avp_ui.dart';
import 'package:flutter/material.dart';
import 'package:pishkhan_mobile/generated/l10n.dart';

import '../../../domain/entities/guarantee_document.dart';

class GuaranteeDocumentTabs extends StatelessWidget {
  const GuaranteeDocumentTabs({
    super.key,
    required this.selected,
    required this.onSelected,
    required this.enabled,
  });
  final GuaranteeDocumentTab selected;
  final ValueChanged<GuaranteeDocumentTab> onSelected;
  final bool enabled;
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Container(
            height: 40,
            decoration: BoxDecoration(
              border: Border(
                bottom: BorderSide(
                  color: selected == GuaranteeDocumentTab.ready
                      ? context.colors.primary
                      : context.colors.borderSubtle,
                  width: selected == GuaranteeDocumentTab.ready ? 2 : .5,
                ),
              ),
            ),
            child: AppButton(
              label: S.current.guaranteeReadyTab,
              variant: AppButtonVariant.text,
              horizontalPadding: 0,
              isActive: enabled,
              foregroundColor: selected == GuaranteeDocumentTab.ready
                  ? context.colors.primary
                  : context.colors.textSecondary,
              labelStyle: AppTypography.bodySmall,
              constrainLabel: true,
              onPressed: () => onSelected(GuaranteeDocumentTab.ready),
            ),
          ),
        ),
        Expanded(
          child: Container(
            height: 40,
            decoration: BoxDecoration(
              border: Border(
                bottom: BorderSide(
                  color: selected == GuaranteeDocumentTab.active
                      ? context.colors.primary
                      : context.colors.borderSubtle,
                  width: selected == GuaranteeDocumentTab.active ? 2 : .5,
                ),
              ),
            ),
            child: AppButton(
              label: S.current.guaranteeActiveTab,
              variant: AppButtonVariant.text,
              horizontalPadding: 0,
              isActive: enabled,
              foregroundColor: selected == GuaranteeDocumentTab.active
                  ? context.colors.primary
                  : context.colors.textSecondary,
              labelStyle: AppTypography.bodySmall,
              constrainLabel: true,
              onPressed: () => onSelected(GuaranteeDocumentTab.active),
            ),
          ),
        ),
        Expanded(
          child: Container(
            height: 40,
            decoration: BoxDecoration(
              border: Border(
                bottom: BorderSide(
                  color: selected == GuaranteeDocumentTab.history
                      ? context.colors.primary
                      : context.colors.borderSubtle,
                  width: selected == GuaranteeDocumentTab.history ? 2 : .5,
                ),
              ),
            ),
            child: AppButton(
              label: S.current.guaranteeHistoryTab,
              variant: AppButtonVariant.text,
              horizontalPadding: 0,
              isActive: enabled,
              foregroundColor: selected == GuaranteeDocumentTab.history
                  ? context.colors.primary
                  : context.colors.textSecondary,
              labelStyle: AppTypography.bodySmall,
              constrainLabel: true,
              onPressed: () => onSelected(GuaranteeDocumentTab.history),
            ),
          ),
        ),
      ],
    );
  }
}
