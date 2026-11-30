import 'package:avp_ui/avp_ui.dart';
import 'package:flutter/material.dart';
import 'package:pishkhan_mobile/generated/l10n.dart';

import '../../../domain/entities/support_report.dart';
import '../../shared/widgets/loan_service_tab_button.dart';

class SupportReportsTabs extends StatelessWidget {
  const SupportReportsTabs({
    super.key,
    required this.selected,
    required this.enabled,
    required this.onSelected,
    required this.hasReports,
  });
  final SupportReportDirection selected;
  final bool enabled;
  final bool hasReports;
  final ValueChanged<SupportReportDirection> onSelected;
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: selected == SupportReportDirection.sent && hasReports
            ? context.colors.surface
            : null,
        borderRadius: AppRadius.borderSm,
      ),
      child: Row(
        children: [
          Expanded(
            child: LoanServiceTabButton(
              label: S.current.supportReportsReceived,
              selected: selected == SupportReportDirection.received,
              enabled: enabled,
              inactiveBorderWidth: 1,
              labelStyle: AppTypography.bodySmall.copyWith(
                fontWeight: FontWeight.w600,
                letterSpacing: 0,
              ),
              onPressed: () => onSelected(SupportReportDirection.received),
            ),
          ),
          Expanded(
            child: LoanServiceTabButton(
              label: S.current.supportReportsSent,
              selected: selected == SupportReportDirection.sent,
              enabled: enabled,
              inactiveBorderWidth: 1,
              labelStyle: AppTypography.bodySmall.copyWith(
                fontWeight: FontWeight.w600,
                letterSpacing: 0,
              ),
              onPressed: () => onSelected(SupportReportDirection.sent),
            ),
          ),
        ],
      ),
    );
  }
}
