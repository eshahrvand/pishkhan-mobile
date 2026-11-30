import 'package:avp_ui/avp_ui.dart';
import 'package:flutter/material.dart';
import 'package:pishkhan_mobile/core/config/constant.dart';
import 'package:pishkhan_mobile/generated/l10n.dart';
import 'package:pishkhan_mobile/shared/widgets/app_request_report_card_detail_row.dart';

import '../../../domain/entities/support_report.dart';
import '../../shared/widgets/loan_selection_card.dart';
import '../../request/widgets/loan_money.dart';
import '../../request/widgets/loan_text_link.dart';
import 'support_report_labels.dart';

class SupportReportCard extends StatelessWidget {
  const SupportReportCard({
    super.key,
    required this.report,
    required this.onReturn,
  });
  final SupportReport report;
  final VoidCallback onReturn;
  @override
  Widget build(BuildContext context) {
    return LoanSelectionCard(
      title: report.counterpartyName,
      titleDirection: TextDirection.rtl,
      selected: false,
      leadingIcon: AvpImage(
        image: report.direction == SupportReportDirection.received
            ? '${AppConstants.baseImage}support_report_send.svg'
            : '${AppConstants.baseImage}support_report_received.svg',
        width: 18,
        height: 18,
      ),
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      borderRadius: BorderRadius.circular(12),
      dividerAsset: '${AppConstants.baseImage}support_report_divider.svg',
      dividerSpacing: 8,
      dividerLayoutHeight: 0,
      dividerPaintHeight: .5,
      trailingAction: report.status == SupportReportStatus.returned
          ? AppBadge(
              label: S.current.supportReportsReturned,
              color: AppBadgeColor.warning,
              background: AppBadgeBackground.outlined,
              corner: AppBadgeCorner.rounded,
            )
          : report.canReturn
          ? LoanTextLink(
              label: S.current.supportReportsReturn,
              onPressed: onReturn,
              showArrow: false,
            )
          : const SizedBox.shrink(),
      onDetails: () {},
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (report.direction == SupportReportDirection.received) ...[
            AppRequestReportCardDetailRow(
              label: supportReportOtherDepositLabel(report.direction),
              value: CurrencyFormatter.toPersianDigits(report.otherDeposit),
            ),
            const SizedBox(height: 8),
            AppRequestReportCardDetailRow(
              label: S.current.supportReportsMyDeposit,
              value: CurrencyFormatter.toPersianDigits(report.myDeposit),
            ),
          ] else ...[
            AppRequestReportCardDetailRow(
              label: S.current.supportReportsMyDeposit,
              value: CurrencyFormatter.toPersianDigits(report.myDeposit),
            ),
            const SizedBox(height: 8),
            AppRequestReportCardDetailRow(
              label: supportReportOtherDepositLabel(report.direction),
              value: CurrencyFormatter.toPersianDigits(report.otherDeposit),
            ),
          ],
          const SizedBox(height: 8),
          SizedBox(
            height: 22,
            child: Row(
              children: [
                Text(
                  S.current.supportReportsAmountPeriod,
                  style: AppTypography.bodySmall.copyWith(
                    color: AppPalette.gray700,
                    letterSpacing: 0,
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Flexible(
                        child: LoanMoney(
                          amountRial: report.amountRial,
                          fontSize: 12,
                          fontWeight: FontWeight.w500,
                          color: AppPalette.gray900,
                          unitImage:
                              '${AppConstants.baseImage}support_report_currency.svg',
                        ),
                      ),
                      const SizedBox(width: 4),
                      Text('-', style: AppTypography.bodySmall),
                      const SizedBox(width: 4),
                      Text(
                        CurrencyFormatter.toPersianDigits('${report.months}'),
                        style: AppTypography.bodySmall.copyWith(
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      const SizedBox(width: 2),
                      Text(
                        S.current.supportReportsMonthSuffix,
                        style: AppTypography.bodySmall.copyWith(
                          fontSize: 10,
                          color: AppPalette.gray600,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 8),
          AppRequestReportCardDetailRow(
            label: S.current.supportReportsDate,
            value: supportReportDate(report.transferredAt),
          ),
        ],
      ),
    );
  }
}
