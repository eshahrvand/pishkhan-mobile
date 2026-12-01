import 'package:avp_ui/avp_ui.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pishkhan_mobile/core/config/constant.dart';
import 'package:pishkhan_mobile/generated/l10n.dart';
import 'package:pishkhan_mobile/shared/widgets/certificate_fields.dart';

import '../../../domain/entities/supporter.dart';
import '../../request/widgets/loan_value_row.dart';
import '../cubit/continuous_support_cubit.dart';
import 'continuous_amount_fields.dart';
import 'continuous_picker_field.dart';
import 'continuous_labels.dart';

class ContinuousScheduleForm extends StatelessWidget {
  const ContinuousScheduleForm({super.key, required this.state});
  final ContinuousSupportState state;
  @override
  Widget build(BuildContext context) {
    final cubit = context.read<ContinuousSupportCubit>();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        CertificateSelect<SupporterTransferMode>(
          label: S.current.continuousTransferType,
          hint: S.current.continuousTransferType,
          value: state.mode,
          options: [
            AppSelectOption(
              value: SupporterTransferMode.amount,
              label: S.current.supporterSpecified,
            ),
            AppSelectOption(
              value: SupporterTransferMode.all,
              label: S.current.continuousAll,
            ),
          ],
          onChanged: cubit.selectTransferMode,
          trailing: const AvpImage(
            image: '${AppConstants.baseImage}loan_request_select_chevron.svg',
            width: 20,
            height: 20,
          ),
        ),
        if (state.mode == SupporterTransferMode.amount) ...[
          const SizedBox(height: 20),
          ContinuousAmountFields(state: state),
        ],
        const SizedBox(height: 20),
        const AvpImage(
          image: '${AppConstants.baseImage}card_features_separator.png',
          width: double.infinity,
          height: 1,
          fit: BoxFit.fill,
        ),
        const SizedBox(height: 20),
        Text(
          S.current.continuousInterval,
          style: certificateLabelStyle(context),
        ),
        const SizedBox(height: 8),
        Row(
          children: [
            Text(
              S.current.continuousEvery,
              style: certificateValueStyle(context),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: AppTextField(
                value: state.intervalInput,
                onChanged: cubit.updateInterval,
                normalizeDigits: true,
                keyboardType: TextInputType.number,
                textAlign: TextAlign.center,
                textStyle: certificateValueStyle(context),
              ),
            ),
            const SizedBox(width: 12),
            Text(
              S.current.continuousDays,
              style: certificateValueStyle(context),
            ),
          ],
        ),
        if (state.isIntervalError)
          Text(
            S.current.continuousNumberInvalid,
            style: AppTypography.bodySmall.copyWith(
              color: context.colors.error,
            ),
          ),
        const SizedBox(height: 20),
        CertificateInput(
          label: S.current.continuousCount,
          hint: S.current.continuousCountHint,
          value: state.countInput,
          numeric: true,
          errorText: state.isCountError
              ? S.current.continuousNumberInvalid
              : null,
          onChanged: cubit.updateCount,
        ),
        const SizedBox(height: 20),
        ContinuousPickerField(
          label: S.current.continuousStartDate,
          hint: S.current.continuousDateHint,
          value: state.startDate == null
              ? ''
              : JalaliDateFormatter.format(state.startDate!),
          icon: '${AppConstants.baseImage}certificate_certCalendar.svg',
          onPressed: cubit.requestStartDate,
        ),
        const SizedBox(height: 20),
        ContinuousPickerField(
          label: S.current.continuousTime,
          hint: S.current.continuousTimeHint,
          value: state.startMinutes == null
              ? ''
              : state.startMinutes == 0
              ? S.current.continuousMidnight
              : CurrencyFormatter.toPersianDigits(state.startTimeInput),
          icon: '${AppConstants.baseImage}continuous_clock.svg',
          onPressed: cubit.requestStartTime,
        ),
        if (state.isScheduleError) ...[
          const SizedBox(height: 8),
          Text(
            S.current.continuousFutureRequired,
            style: AppTypography.bodySmall.copyWith(
              color: context.colors.error,
            ),
          ),
        ],
        if (state.schedule != null) ...[
          const SizedBox(height: 20),
          LoanValueRow(
            label: S.current.continuousEndDate,
            value: continuousDate(state.schedule!.endsAt),
            height: 44,
            bordered: false,
            valueFontSize: 14,
          ),
        ],
      ],
    );
  }
}
