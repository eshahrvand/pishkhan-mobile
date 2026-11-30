import 'package:avp_ui/avp_ui.dart';
import 'package:flutter/material.dart';
import 'package:pishkhan_mobile/core/config/constant.dart';
import 'package:pishkhan_mobile/generated/l10n.dart';

import '../../request/widgets/loan_value_row.dart';

class SupporterDurationControl extends StatelessWidget {
  const SupporterDurationControl({
    super.key,
    required this.months,
    required this.position,
    required this.minimum,
    required this.maximum,
    required this.onChanged,
  });
  final int months;
  final double position;
  final int minimum;
  final int maximum;
  final ValueChanged<double> onChanged;
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        LoanValueRow(
          label: S.current.supporterDuration,
          height: 44,
          borderColor: context.colors.border,
          valueContent: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                '$months',
                style: AppTypography.bodyMedium.copyWith(
                  color: context.colors.primary,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(width: 4),
              const AvpImage(
                image: '${AppConstants.baseImage}loan_request_month_unit.svg',
                color: AppPalette.gray700,
                width: 20,
                height: 20,
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              LayoutBuilder(
                builder: (context, constraints) => AppSlider(
                  width: constraints.maxWidth,
                  singleThumb: true,
                  values: RangeValues(0, position),
                  onChanged: (values) => onChanged(values.end),
                ),
              ),
              const SizedBox(height: 2),
              Row(
                textDirection: TextDirection.ltr,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    '$minimum ${S.current.supporterMonths}',
                    style: AppTypography.bodySmall,
                  ),
                  Text(
                    '$maximum ${S.current.supporterMonths}',
                    style: AppTypography.bodySmall,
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
