import 'package:avp_ui/avp_ui.dart';
import 'package:flutter/material.dart';
import 'package:pishkhan_mobile/core/config/constant.dart';
import 'package:pishkhan_mobile/generated/l10n.dart';

import '../../../domain/entities/loan_credit_assessment.dart';
import 'loan_money.dart';
import 'loan_value_row.dart';

/// The existing loan sliders, shared by application and standalone estimation.
class LoanAmountControls extends StatelessWidget {
  const LoanAmountControls({
    super.key,
    required this.amountRial,
    required this.months,
    required this.minimumRial,
    required this.maximumRial,
    required this.minimumMonths,
    required this.maximumMonths,
    required this.amountPosition,
    required this.monthsPosition,
    required this.assessment,
    required this.onAmountChanged,
    required this.onMonthsChanged,
    this.showCreditBands = true,
    this.monthsLabel,
  });
  final int amountRial;
  final int months;
  final int minimumRial;
  final int maximumRial;
  final int minimumMonths;
  final int maximumMonths;
  final double amountPosition;
  final double monthsPosition;
  final LoanCreditAssessment assessment;
  final ValueChanged<double> onAmountChanged;
  final ValueChanged<double> onMonthsChanged;
  final bool showCreditBands;
  final String? monthsLabel;
  @override
  Widget build(BuildContext context) {
    // LayoutBuilder measures the available track width, including compact viewports.
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        LoanValueRow(
          height: 44,
          valueWidth: 140,
          padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 11),
          backgroundColor: AppPalette.gray25,
          labelStyle: AppTypography.bodySmall.copyWith(
            fontWeight: FontWeight.w500,
            letterSpacing: 0,
            color: context.colors.textSecondary,
          ),
          label: S.current.loanRequestAmount,
          valueContent: LoanMoney(amountRial: amountRial, highlightUnit: true),
          icon: '${AppConstants.baseImage}loan_request_coins.svg',
        ),
        const SizedBox(height: 16),
        LayoutBuilder(
          builder: (context, constraints) {
            return AppSlider(
              singleThumb: true,
              width: constraints.maxWidth,
              extraBars: [
                if (showCreditBands) ...[
                  AppSliderExtraBar(
                    start: 0,
                    end: assessment.amountGreenEnd,
                    color: AppPalette.success400,
                    top: 10,
                  ),
                  AppSliderExtraBar(
                    start: assessment.amountRedStart,
                    end: 1,
                    color: AppPalette.error400,
                    top: 20,
                    paintOverProgress: true,
                  ),
                ],
              ],
              values: RangeValues(0, amountPosition),
              onChanged: (value) {
                onAmountChanged(value.end);
              },
            );
          },
        ),
        const SizedBox(height: 2),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          textDirection: TextDirection.ltr,
          children: [
            LoanMoney(
              amountRial: minimumRial,
              fontSize: 12,
              color: AppPalette.gray600,
              fontWeight: FontWeight.w400,
            ),
            LoanMoney(
              amountRial: maximumRial,
              fontSize: 12,
              color: AppPalette.gray600,
              fontWeight: FontWeight.w400,
            ),
          ],
        ),
        const SizedBox(height: 24),
        LoanValueRow(
          height: 44,
          valueWidth: 140,
          padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 11),
          backgroundColor: AppPalette.gray25,
          labelStyle: AppTypography.bodySmall.copyWith(
            fontWeight: FontWeight.w500,
            letterSpacing: 0,
            color: context.colors.textSecondary,
          ),
          label: monthsLabel ?? S.current.loanRequestMonths,
          valueContent: Row(
            mainAxisSize: MainAxisSize.min,
            textDirection: TextDirection.ltr,
            children: [
              const AvpImage(
                image: '${AppConstants.baseImage}loan_request_month_unit.svg',
                width: 18,
                height: 18,
              ),
              const SizedBox(width: 8),
              Text(
                CurrencyFormatter.toPersianDigits(months.toString()),
                style: AppTypography.bodyMedium.copyWith(
                  fontWeight: FontWeight.w600,
                  letterSpacing: 0,
                  color: AppPalette.gray800,
                ),
              ),
            ],
          ),
          icon: '${AppConstants.baseImage}loan_request_calendar.svg',
        ),
        const SizedBox(height: 16),
        LayoutBuilder(
          builder: (context, constraints) {
            return AppSlider(
              singleThumb: true,
              width: constraints.maxWidth,
              values: RangeValues(0, monthsPosition),
              onChanged: (value) {
                onMonthsChanged(value.end);
              },
            );
          },
        ),
        const SizedBox(height: 2),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          textDirection: TextDirection.ltr,
          children: [
            Text(
              '${CurrencyFormatter.toPersianDigits(minimumMonths.toString())} ${S.current.loanRequestMonthUnit}',
              style: AppTypography.bodySmall.copyWith(
                color: AppPalette.gray600,
                letterSpacing: 0,
              ),
            ),
            Text(
              '${CurrencyFormatter.toPersianDigits(maximumMonths.toString())} ${S.current.loanRequestMonthUnit}',
              style: AppTypography.bodySmall.copyWith(
                color: AppPalette.gray600,
                letterSpacing: 0,
              ),
            ),
          ],
        ),
      ],
    );
  }
}
