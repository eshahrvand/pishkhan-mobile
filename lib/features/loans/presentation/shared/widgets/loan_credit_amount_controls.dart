import 'package:avp_ui/avp_ui.dart';
import 'package:flutter/material.dart';
import 'package:pishkhan_mobile/core/config/constant.dart';
import 'package:pishkhan_mobile/generated/l10n.dart';

import '../../request/widgets/loan_money.dart';
import '../../request/widgets/loan_value_row.dart';

class LoanCreditAmountControls extends StatelessWidget {
  const LoanCreditAmountControls({
    super.key,
    required this.amountRial,
    required this.position,
    required this.millionTomans,
    required this.maximumRial,
    required this.minimumRial,
    required this.onChanged,
    this.label,
    this.sliderSpacing = 20,
    this.sliderHorizontalPadding = 0,
    this.labelSpacing = 0,
  });
  final int amountRial;
  final double position;
  final double millionTomans;
  final int maximumRial;
  final String? label;
  final double sliderSpacing;
  final double sliderHorizontalPadding;
  final double labelSpacing;
  final int minimumRial;
  final ValueChanged<double> onChanged;
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        LoanValueRow(
          label: label ?? S.current.depositCreditTransferAmount,
          height: 44,
          borderColor: context.colors.border,
          valueWidth: 130,
          padding: const EdgeInsets.symmetric(horizontal: 14),
          valueContent: LoanMoney(
            amountRial: amountRial,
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
                CurrencyFormatter.format(millionTomans),
              ),
              style: AppTypography.bodySmall.copyWith(
                color: AppPalette.gray600,
                fontWeight: FontWeight.w400,
                letterSpacing: 0,
              ),
            ),
          ],
        ),
        SizedBox(height: sliderSpacing),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: sliderHorizontalPadding),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              LayoutBuilder(
                builder: (context, constraints) => AppSlider(
                  // Reserve the right half-thumb gutter from the reference frame.
                  width:
                      constraints.maxWidth -
                      (sliderHorizontalPadding == 0 ? 12 : 0),
                  singleThumb: true,
                  values: RangeValues(0, position),
                  onChanged: (values) => onChanged(values.end),
                ),
              ),
              SizedBox(height: labelSpacing),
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
                    amountRial: maximumRial,
                    fontSize: 12,
                    fontWeight: FontWeight.w400,
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}
