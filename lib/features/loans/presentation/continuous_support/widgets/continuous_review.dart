import 'package:avp_ui/avp_ui.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pishkhan_mobile/core/config/constant.dart';
import 'package:pishkhan_mobile/generated/l10n.dart';

import '../../../domain/entities/supporter.dart';
import '../cubit/continuous_support_cubit.dart';
import 'continuous_labels.dart';
import 'continuous_review_row.dart';

class ContinuousReview extends StatelessWidget {
  const ContinuousReview({super.key, required this.state});
  final ContinuousSupportState state;
  @override
  Widget build(BuildContext context) {
    final cubit = context.read<ContinuousSupportCubit>();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          S.current.continuousReviewIntro,
          style: AppTypography.bodyMedium.copyWith(
            fontWeight: FontWeight.w500,
            height: 20 / 14,
            letterSpacing: 0,
          ),
        ),
        const SizedBox(height: 20),
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: AppPalette.brand25,
            borderRadius: BorderRadius.circular(10),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              ContinuousReviewRow(
                label: S.current.continuousReviewSource,
                value: CurrencyFormatter.toPersianDigits(state.source!.number),
                dividerAsset:
                    '${AppConstants.baseImage}continuous_review_source_divider.svg',
              ),
              const SizedBox(height: 12),
              ContinuousReviewRow(
                label: S.current.continuousReviewRecipient,
                value: CurrencyFormatter.toPersianDigits(
                  state.recipient!.number,
                ),
                dividerAsset:
                    '${AppConstants.baseImage}continuous_review_destination_divider.svg',
              ),
              const SizedBox(height: 12),
              Text(
                state.recipient!.name,
                textAlign: TextAlign.left,
                style: AppTypography.bodySmall.copyWith(
                  fontWeight: FontWeight.w500,
                  letterSpacing: 0,
                ),
              ),
              const SizedBox(height: 12),
              if (state.mode == SupporterTransferMode.all)
                ContinuousReviewRow(
                  label: S.current.continuousReviewAmount,
                  value: S.current.continuousAll,
                  dividerAsset:
                      '${AppConstants.baseImage}continuous_review_all_divider.svg',
                )
              else ...[
                ContinuousReviewRow(
                  label: S.current.continuousReviewAmount,
                  dividerAsset:
                      '${AppConstants.baseImage}continuous_review_amount_divider.svg',
                  valueContent: Row(
                    mainAxisSize: MainAxisSize.min,
                    textDirection: TextDirection.ltr,
                    children: [
                      const SizedBox(
                        width: 18,
                        height: 18,
                        child: Center(
                          child: AvpImage(
                            image:
                                '${AppConstants.baseImage}continuous_review_currency.svg',
                            width: 12.7952,
                            height: 12.7572,
                          ),
                        ),
                      ),
                      const SizedBox(width: 4),
                      Flexible(
                        child: Text(
                          CurrencyFormatter.format(state.amountRial!),
                          style: AppTypography.bodySmall.copyWith(
                            fontWeight: FontWeight.w500,
                            letterSpacing: 0,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 12),
                ContinuousReviewRow(
                  label: S.current.continuousReviewMonths,
                  dividerAsset:
                      '${AppConstants.baseImage}continuous_review_month_divider.svg',
                  valueContent: Row(
                    mainAxisSize: MainAxisSize.min,
                    textDirection: TextDirection.ltr,
                    children: [
                      const AvpImage(
                        image:
                            '${AppConstants.baseImage}continuous_review_month.svg',
                        width: 18,
                        height: 18,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        CurrencyFormatter.toPersianDigits('${state.months}'),
                        style: AppTypography.bodySmall.copyWith(
                          fontWeight: FontWeight.w500,
                          letterSpacing: 0,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
              const SizedBox(height: 12),
              ContinuousReviewRow(
                label: S.current.continuousReviewInterval,
                value: continuousInterval(state.schedule!.intervalDays),
                dividerAsset:
                    '${AppConstants.baseImage}continuous_review_period_divider.svg',
              ),
              const SizedBox(height: 12),
              ContinuousReviewRow(
                label: S.current.continuousReviewCount,
                value:
                    '${CurrencyFormatter.toPersianDigits('${state.schedule!.count}')} ${S.current.continuousTimes}',
                dividerAsset:
                    '${AppConstants.baseImage}continuous_review_count_divider.svg',
              ),
              const SizedBox(height: 12),
              ContinuousReviewRow(
                label: S.current.continuousReviewStart,
                value: continuousDateTime(state.schedule!.startsAt),
                dividerAsset:
                    '${AppConstants.baseImage}continuous_review_start_divider.svg',
              ),
              const SizedBox(height: 12),
              ContinuousReviewRow(
                label: S.current.continuousReviewEnd,
                value: continuousDate(state.schedule!.endsAt),
                dividerAsset:
                    '${AppConstants.baseImage}continuous_review_end_divider.svg',
              ),
            ],
          ),
        ),
        const SizedBox(height: 20),
        const AvpImage(
          image: '${AppConstants.baseImage}continuous_review_section.svg',
          height: 1,
          width: double.infinity,
          fit: BoxFit.fill,
        ),
        const SizedBox(height: 20),
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            AppCheckbox(
              value: state.smsEnabled,
              onChanged: cubit.updateSmsEnabled,
              size: AppCheckboxSize.md,
            ),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                S.current.continuousSms,
                style: AppTypography.bodyMedium.copyWith(
                  fontWeight: FontWeight.w500,
                  height: 20 / 14,
                  letterSpacing: 0,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 20),
        const AvpImage(
          image:
              '${AppConstants.baseImage}continuous_review_description_divider.svg',
          height: 1,
          width: double.infinity,
          fit: BoxFit.fill,
        ),
        const SizedBox(height: 20),
        Text(
          S.current.depositCreditDescription,
          style: AppTypography.bodySmall.copyWith(
            fontWeight: FontWeight.w500,
            color: AppPalette.gray700,
            letterSpacing: 0,
          ),
        ),
        const SizedBox(height: 8),
        AppTextField(
          value: state.description,
          hintText: S.current.continuousDescriptionHint,
          onChanged: cubit.updateDescription,
          multilineHeight: 80,
          minLines: 3,
          maxLines: null,
          textStyle: AppTypography.bodyMedium.copyWith(
            fontWeight: FontWeight.w400,
            height: 20 / 14,
            letterSpacing: 0,
          ),
        ),
      ],
    );
  }
}
