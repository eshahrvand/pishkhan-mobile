import 'package:avp_ui/avp_ui.dart';
import 'package:flutter/material.dart';
import 'package:pishkhan_mobile/core/config/constant.dart';
import 'package:pishkhan_mobile/generated/l10n.dart';
import 'package:pishkhan_mobile/shared/widgets/app_request_report_card_detail_row.dart';

import '../../../domain/entities/installment_debit.dart';
import '../../shared/widgets/loan_selection_card.dart';
import '../../request/widgets/loan_money.dart';
import '../../request/widgets/loan_text_link.dart';
import '../../request/widgets/loan_value_row.dart';

class DebitLoanSummaryCard extends StatelessWidget {
  const DebitLoanSummaryCard({
    super.key,
    required this.summary,
    required this.onDetails,
  });
  final DebitLoanSummary summary;
  final VoidCallback onDetails;
  @override
  Widget build(BuildContext context) {
    return LoanSelectionCard(
      title: summary.loan.isMine
          ? CurrencyFormatter.toPersianDigits(summary.loan.number)
          : summary.loan.borrowerName,
      titleDirection: summary.loan.isMine
          ? TextDirection.ltr
          : TextDirection.rtl,
      leadingIcon: summary.loan.isMine
          ? const AvpImage(
              image: '${AppConstants.baseImage}installment_coins.svg',
              width: 16,
              height: 16,
            )
          : null,
      selected: false,
      borderRadius: BorderRadius.circular(12),
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      dividerAsset: '${AppConstants.baseImage}support_report_divider.svg',
      dividerLayoutHeight: 0,
      dividerPaintHeight: .5,
      trailingAction: LoanTextLink(
        label: S.current.debitViewEdit,
        onPressed: onDetails,
        showArrow: false,
      ),
      onDetails: onDetails,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (!summary.loan.isMine) ...[
            AppRequestReportCardDetailRow(
              label: S.current.debitLoanNumberLabel,
              value: CurrencyFormatter.toPersianDigits(summary.loan.number),
            ),
            const SizedBox(height: 8),
          ],
          AppRequestReportCardDetailRow(
            label: S.current.debitRemainingLabel,
            value: CurrencyFormatter.toPersianDigits(
              '${summary.loan.remainingInstallments}',
            ),
          ),
          const SizedBox(height: 8),
          LoanValueRow(
            label: S.current.debitInstallmentLabel,
            bordered: false,
            padding: EdgeInsets.zero,
            height: 22,
            valueContent: LoanMoney(
              amountRial: summary.loan.installmentRial,
              fontSize: 12,
              fontWeight: FontWeight.w500,
              color: AppPalette.gray900,
              unitImage: '${AppConstants.baseImage}support_report_currency.svg',
            ),
          ),
          const SizedBox(height: 8),
          const AvpImage(
            image: '${AppConstants.baseImage}installment_section.png',
            width: double.infinity,
            height: 1,
            fit: BoxFit.fill,
          ),
          const SizedBox(height: 8),
          if (summary.loan.isMine)
            AppRequestReportCardDetailRow(
              label: S.current.debitBackingCount,
              value: CurrencyFormatter.toPersianDigits(
                '${summary.backingDepositCount}',
              ),
            )
          else
            for (var index = 0; index < summary.myDeposits.length; index++) ...[
              LoanValueRow(
                label: index == 0
                    ? S.current.debitYourFirstDeposit
                    : S.current.debitYourSecondDeposit,
                value: CurrencyFormatter.toPersianDigits(
                  summary.myDeposits[index].number,
                ),
                valueFontSize: 12,
                color: AppPalette.warning700,
                bordered: false,
                height: 22,
                padding: EdgeInsets.zero,
              ),
              if (index < summary.myDeposits.length - 1)
                const SizedBox(height: 8),
            ],
        ],
      ),
    );
  }
}
