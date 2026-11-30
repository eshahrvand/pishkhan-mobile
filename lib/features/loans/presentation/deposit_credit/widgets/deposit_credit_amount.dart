import 'package:avp_ui/avp_ui.dart';
import 'package:flutter/material.dart';
import 'package:pishkhan_mobile/core/config/constant.dart';
import 'package:pishkhan_mobile/generated/l10n.dart';

import '../../../domain/entities/deposit_credit.dart';
import '../../request/widgets/loan_money.dart';
import '../../request/widgets/loan_value_row.dart';

class DepositCreditAmount extends StatelessWidget {
  const DepositCreditAmount({
    super.key,
    required this.allocation,
    required this.minimumRial,
    required this.onChanged,
  });
  final DepositCreditAllocation allocation;
  final int minimumRial;
  final ValueChanged<double> onChanged;
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        LoanValueRow(
          label: S.current.depositCreditTransferAmount,
          height: 44,
          borderColor: context.colors.border,
          valueWidth: 130,
          padding: const EdgeInsets.symmetric(horizontal: 14),
          valueContent: LoanMoney(
            amountRial: allocation.amountRial,
            fontSize: 14,
            color: context.colors.primary,
            fontWeight: FontWeight.w600,
            unitSize: 20,
          ),
        ),
        const SizedBox(height: 8),
        Row(
          children: [
            const AvpImage(
              image: '${AppConstants.baseImage}deposit_credit_info.svg',
              width: 14,
              height: 14,
            ),
            const SizedBox(width: 8),
            Text(
              S.current.depositCreditTomanAmount(
                CurrencyFormatter.format(allocation.millionTomans),
              ),
              style: AppTypography.bodySmall.copyWith(
                color: AppPalette.gray600,
                fontWeight: FontWeight.w400,
                letterSpacing: 0,
              ),
            ),
          ],
        ),
        const SizedBox(height: 20),
        LayoutBuilder(
          builder: (context, constraints) => AppSlider(
            // Reserve the right half-thumb gutter from the reference frame.
            width: constraints.maxWidth - 12,
            singleThumb: true,
            values: RangeValues(0, allocation.position),
            onChanged: (values) => onChanged(values.end),
          ),
        ),
        Row(
          textDirection: TextDirection.ltr,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            LoanMoney(
              amountRial: minimumRial,
              fontSize: 12,
              fontWeight: FontWeight.w400,
            ),
            LoanMoney(
              amountRial: allocation.deposit.creditRial,
              fontSize: 12,
              fontWeight: FontWeight.w400,
            ),
          ],
        ),
      ],
    );
  }
}
