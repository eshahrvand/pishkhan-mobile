import '../../shared/widgets/loan_service_tab_button.dart';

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
          child: LoanServiceTabButton(
            label: S.current.guaranteeReadyTab,
            selected: selected == GuaranteeDocumentTab.ready,
            enabled: enabled,
            onPressed: () => onSelected(GuaranteeDocumentTab.ready),
          ),
        ),
        Expanded(
          child: LoanServiceTabButton(
            label: S.current.guaranteeActiveTab,
            selected: selected == GuaranteeDocumentTab.active,
            enabled: enabled,
            onPressed: () => onSelected(GuaranteeDocumentTab.active),
          ),
        ),
        Expanded(
          child: LoanServiceTabButton(
            label: S.current.guaranteeHistoryTab,
            selected: selected == GuaranteeDocumentTab.history,
            enabled: enabled,
            onPressed: () => onSelected(GuaranteeDocumentTab.history),
          ),
        ),
      ],
    );
  }
}
