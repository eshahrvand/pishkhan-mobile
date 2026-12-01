import 'package:avp_ui/avp_ui.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pishkhan_mobile/core/config/constant.dart';
import 'package:pishkhan_mobile/generated/l10n.dart';
import 'package:pishkhan_mobile/shared/widgets/certificate_fields.dart';

import '../cubit/continuous_support_cubit.dart';

class ContinuousAmountFields extends StatelessWidget {
  const ContinuousAmountFields({super.key, required this.state});
  final ContinuousSupportState state;
  @override
  Widget build(BuildContext context) {
    final cubit = context.read<ContinuousSupportCubit>();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        CertificateInput(
          label: S.current.continuousAmount,
          hint: S.current.continuousAmountHint,
          value: state.amountRial == null
              ? state.amountInput
              : CurrencyFormatter.format(state.amountRial!),
          numeric: true,
          errorText: state.isAmountError
              ? S.current.continuousNumberInvalid
              : null,
          onChanged: cubit.updateAmount,
          addonEnd: const ColoredBox(
            color: AppPalette.gray100,
            child: SizedBox(
              width: 48,
              height: 44,
              child: Center(
                child: AvpImage(
                  image:
                      '${AppConstants.baseImage}continuous_input_currency.svg',
                  width: 14.2167,
                  height: 14.1746,
                ),
              ),
            ),
          ),
        ),
        if (state.amountRial != null) ...[
          const SizedBox(height: 8),
          Row(
            children: [
              const AvpImage(
                image: '${AppConstants.baseImage}continuous_amount_info.svg',
                width: 14,
                height: 14,
              ),
              const SizedBox(width: 8),
              Text(
                S.current.depositCreditTomanAmount(
                  CurrencyFormatter.format(state.millionTomans),
                ),
                style: AppTypography.bodySmall.copyWith(
                  color: AppPalette.gray600,
                  letterSpacing: 0,
                ),
              ),
            ],
          ),
        ],
        const SizedBox(height: 20),
        CertificateInput(
          label: S.current.continuousMonths,
          hint: S.current.continuousMonthsHint,
          value: state.monthsInput,
          numeric: true,
          errorText: state.isMonthsError
              ? S.current.continuousNumberInvalid
              : null,
          onChanged: cubit.updateMonths,
          addonEnd: const ColoredBox(
            color: AppPalette.gray100,
            child: SizedBox(
              width: 48,
              height: 44,
              child: Center(
                child: AvpImage(
                  image: '${AppConstants.baseImage}continuous_input_month.svg',
                  width: 20,
                  height: 20,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
