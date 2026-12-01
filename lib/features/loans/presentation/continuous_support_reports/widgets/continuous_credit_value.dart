import 'package:avp_ui/avp_ui.dart';
import 'package:flutter/material.dart';
import 'package:pishkhan_mobile/core/config/constant.dart';
import 'package:pishkhan_mobile/generated/l10n.dart';

import '../../../domain/entities/continuous_support.dart';
import '../../../domain/entities/supporter.dart';
import '../../request/widgets/loan_money.dart';

class ContinuousCreditValue extends StatelessWidget {
  const ContinuousCreditValue({super.key, required this.transfer});
  final ContinuousTransfer transfer;
  @override
  Widget build(BuildContext context) {
    if (transfer.mode == SupporterTransferMode.all) {
      return Text(
        S.current.continuousAll,
        style: AppTypography.bodySmall.copyWith(
          fontWeight: FontWeight.w500,
          letterSpacing: 0,
        ),
      );
    }
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Flexible(
          child: LoanMoney(
            amountRial: transfer.amountRial!,
            fontSize: 12,
            fontWeight: FontWeight.w500,
            color: AppPalette.gray900,
            unitImage: '${AppConstants.baseImage}support_report_currency.svg',
          ),
        ),
        const SizedBox(width: 4),
        Text('-', style: AppTypography.bodySmall),
        const SizedBox(width: 4),
        Text(
          '${CurrencyFormatter.toPersianDigits('${transfer.months}')} ${S.current.supportReportsMonthSuffix}',
          style: AppTypography.bodySmall.copyWith(
            fontSize: 10,
            color: AppPalette.gray600,
            letterSpacing: 0,
          ),
        ),
      ],
    );
  }
}
