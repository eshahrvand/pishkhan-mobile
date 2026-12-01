import 'package:avp_ui/avp_ui.dart';
import 'package:flutter/material.dart';
import 'package:pishkhan_mobile/core/config/constant.dart';
import 'package:pishkhan_mobile/generated/l10n.dart';
import 'package:pishkhan_mobile/shared/widgets/app_request_report_card_detail_row.dart';

import '../../../domain/entities/continuous_support.dart';
import '../../request/widgets/loan_text_link.dart';
import '../../request/widgets/loan_value_row.dart';
import '../../shared/widgets/loan_selection_card.dart';
import '../../continuous_support/widgets/continuous_labels.dart';
import 'continuous_credit_value.dart';

class ContinuousPlanCard extends StatelessWidget {
  const ContinuousPlanCard({
    super.key,
    required this.plan,
    required this.onDetails,
  });
  final ContinuousPlan plan;
  final VoidCallback onDetails;
  @override
  Widget build(BuildContext context) {
    return LoanSelectionCard(
      title: plan.request.recipient.name,
      titleDirection: TextDirection.rtl,
      leadingIcon: null,
      selected: false,
      borderRadius: BorderRadius.circular(12),
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      dividerAsset: '${AppConstants.baseImage}support_report_divider.svg',
      dividerLayoutHeight: 0,
      dividerPaintHeight: .5,
      trailingAction: LoanTextLink(
        label: S.current.reportDetails,
        onPressed: onDetails,
        showArrow: false,
      ),
      onDetails: onDetails,
      child: Column(
        children: [
          AppRequestReportCardDetailRow(
            label: S.current.continuousMyDeposit,
            value: CurrencyFormatter.toPersianDigits(
              plan.request.source.number,
            ),
          ),
          const SizedBox(height: 8),
          AppRequestReportCardDetailRow(
            label: S.current.continuousRecipientDepositLabel,
            value: CurrencyFormatter.toPersianDigits(
              plan.request.recipient.number,
            ),
          ),
          const SizedBox(height: 8),
          const AvpImage(
            image: '${AppConstants.baseImage}continuous_report_row_divider.png',
            width: double.infinity,
            height: 1,
            fit: BoxFit.fill,
          ),
          const SizedBox(height: 8),
          LoanValueRow(
            label: S.current.continuousCreditPeriod,
            valueContent: ContinuousCreditValue(
              transfer: plan.request.transfer,
            ),
            height: 22,
            bordered: false,
            padding: EdgeInsets.zero,
          ),
          const SizedBox(height: 8),
          AppRequestReportCardDetailRow(
            label: S.current.continuousPeriodLabel,
            value: continuousInterval(plan.request.schedule.intervalDays),
          ),
          const SizedBox(height: 8),
          AppRequestReportCardDetailRow(
            label: S.current.continuousStartLabel,
            value: continuousDateTime(plan.request.schedule.startsAt),
          ),
        ],
      ),
    );
  }
}
