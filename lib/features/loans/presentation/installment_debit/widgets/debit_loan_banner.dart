import 'package:avp_ui/avp_ui.dart';
import 'package:flutter/material.dart';
import 'package:pishkhan_mobile/generated/l10n.dart';
import 'package:pishkhan_mobile/shared/widgets/app_request_report_card_detail_row.dart';

import '../../../domain/entities/installment_debit.dart';

class DebitLoanBanner extends StatelessWidget {
  const DebitLoanBanner({super.key, required this.loan});
  final DebitLoan loan;
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: AppPalette.brand50,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: [
          AppRequestReportCardDetailRow(
            label: S.current.debitLoanNumberLabel,
            value: CurrencyFormatter.toPersianDigits(loan.number),
          ),
          if (!loan.isMine) ...[
            const SizedBox(height: 8),
            AppRequestReportCardDetailRow(
              label: S.current.debitBorrowerLabel,
              value: loan.borrowerName,
            ),
          ],
        ],
      ),
    );
  }
}
