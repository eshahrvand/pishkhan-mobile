import 'package:avp_ui/avp_ui.dart';
import 'package:flutter/material.dart';
import 'package:pishkhan_mobile/core/config/constant.dart';
import 'package:pishkhan_mobile/generated/l10n.dart';
import 'package:pishkhan_mobile/shared/widgets/app_request_report_card_detail_row.dart';

import '../../../domain/entities/continuous_support.dart';
import '../../shared/widgets/loan_selection_card.dart';
import '../../request/widgets/loan_text_link.dart';
import '../../continuous_support/widgets/continuous_labels.dart';
import 'continuous_report_labels.dart';

class ContinuousOccurrenceCard extends StatelessWidget {
  const ContinuousOccurrenceCard({
    super.key,
    required this.occurrence,
    required this.onCancel,
  });
  final ContinuousOccurrence occurrence;
  final VoidCallback onCancel;
  @override
  Widget build(BuildContext context) {
    return LoanSelectionCard(
      title: continuousDateTime(occurrence.scheduledAt),
      titleDirection: TextDirection.ltr,
      titleStyle: AppTypography.bodySmall.copyWith(
        fontWeight: FontWeight.w500,
        letterSpacing: 0,
      ),
      selected: false,
      leadingIcon: const SizedBox.square(
        dimension: 18,
        child: AvpImage(
          image: '${AppConstants.baseImage}loan_request_calendar.svg',
        ),
      ),
      borderRadius: BorderRadius.circular(12),
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      dividerAsset: '${AppConstants.baseImage}support_report_divider.svg',
      dividerLayoutHeight: 0,
      dividerPaintHeight: .5,
      onDetails: () => {},
      trailingAction: occurrence.canCancel
          ? LoanTextLink(
              label: S.current.continuousCancelOne,
              color: AppPalette.error600,
              showArrow: false,
              onPressed: onCancel,
            )
          : const SizedBox.shrink(),
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  S.current.continuousStatusLabel,
                  style: AppTypography.bodySmall.copyWith(
                    color: AppPalette.gray700,
                    letterSpacing: 0,
                  ),
                ),
              ),
              AppBadge(
                label: continuousStatusLabel(occurrence.status),
                color: continuousStatusColor(occurrence.status),
                background: AppBadgeBackground.outlined,
                corner: AppBadgeCorner.rounded,
              ),
            ],
          ),
          if (occurrence.cancelledAt != null ||
              occurrence.transferredAt != null) ...[
            const SizedBox(height: 8),
            const AvpImage(
              image:
                  '${AppConstants.baseImage}continuous_report_row_divider.png',
              width: double.infinity,
              height: 1,
              fit: BoxFit.fill,
            ),
            const SizedBox(height: 8),
            AppRequestReportCardDetailRow(
              label: occurrence.status == ContinuousOccurrenceStatus.cancelled
                  ? S.current.continuousCancelledAt
                  : S.current.continuousTransferredAt,
              value: continuousDateTime(
                occurrence.cancelledAt ?? occurrence.transferredAt!,
              ),
            ),
          ],
        ],
      ),
    );
  }
}
