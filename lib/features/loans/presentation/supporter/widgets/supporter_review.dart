import 'package:avp_ui/avp_ui.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pishkhan_mobile/core/config/constant.dart';
import 'package:pishkhan_mobile/generated/l10n.dart';

import '../../deposit_credit/widgets/deposit_credit_labels.dart';
import '../../request/widgets/loan_money.dart';
import '../../request/widgets/loan_value_row.dart';
import '../cubit/supporter_cubit.dart';

class SupporterReview extends StatelessWidget {
  const SupporterReview({super.key, required this.state});
  final SupporterState state;
  @override
  Widget build(BuildContext context) {
    final cubit = context.read<SupporterCubit>();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: AppPalette.gray25,
            border: Border.all(color: context.colors.borderSubtle),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Column(
            children: [
              LoanValueRow(
                label: S.current.supporterSource,
                value: state.source!.number,
                bordered: false,
                backgroundColor: Colors.transparent,
                valueFontSize: 12,
                valueDirection: TextDirection.ltr,
                padding: EdgeInsets.zero,
              ),
              const SizedBox(height: 12),
              LoanValueRow(
                label: S.current.depositCreditTypeLabel,
                bordered: false,
                backgroundColor: Colors.transparent,
                padding: EdgeInsets.zero,
                valueContent: AppBadge(
                  label: creditDepositTypeLabel(state.source!.type),
                  color: AppBadgeColor.primary,
                  background: AppBadgeBackground.outlined,
                  corner: AppBadgeCorner.rounded,
                ),
              ),
              const SizedBox(height: 12),
              const AvpImage(
                image:
                    '${AppConstants.baseImage}deposit_credit_review_divider.svg',
                width: double.infinity,
                height: .5,
              ),
              const SizedBox(height: 12),
              for (final period in state.periodTotals) ...[
                LoanValueRow(
                  label: '${period.months} ${S.current.supporterMonths}',
                  bordered: false,
                  backgroundColor: Colors.transparent,
                  padding: EdgeInsets.zero,
                  valueContent: LoanMoney(
                    amountRial: period.amountRial,
                    fontSize: 12,
                    unitSize: 18,
                  ),
                ),
                const SizedBox(height: 12),
              ],
              const AvpImage(
                image:
                    '${AppConstants.baseImage}deposit_credit_review_divider.svg',
                width: double.infinity,
                height: .5,
              ),
              const SizedBox(height: 12),
              LoanValueRow(
                label: S.current.supporterTotal,
                bordered: false,
                backgroundColor: Colors.transparent,
                padding: EdgeInsets.zero,
                valueContent: LoanMoney(
                  amountRial: state.totalRial,
                  color: context.colors.primary,
                  fontSize: 12,
                  unitSize: 18,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        Material(
          color: AppPalette.brand50,
          borderRadius: AppRadius.borderSm,
          child: InkWell(
            onTap: cubit.requestDetails,
            borderRadius: AppRadius.borderSm,
            hoverColor: Colors.transparent,
            highlightColor: Colors.transparent,
            splashFactory: NoSplash.splashFactory,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      S.current.supporterDetails,
                      style: AppTypography.bodySmall.copyWith(
                        fontWeight: FontWeight.w600,
                        letterSpacing: 0,
                      ),
                    ),
                  ),
                  const AvpImage(
                    image:
                        '${AppConstants.baseImage}deposit_credit_chevron.svg',
                    width: 20,
                    height: 20,
                  ),
                ],
              ),
            ),
          ),
        ),
        const SizedBox(height: 12),
        Divider(height: 1, color: context.colors.borderSubtle),
        const SizedBox(height: 12),
        Text(
          S.current.depositCreditDescription,
          style: AppTypography.bodySmall.copyWith(
            fontWeight: FontWeight.w500,
            color: AppPalette.gray700,
            letterSpacing: 0,
          ),
        ),
        const SizedBox(height: 6),
        AppTextField(
          hintText: S.current.depositCreditDescriptionHint,
          value: state.description,
          onChanged: cubit.updateDescription,
          multilineHeight: 130,
          minLines: 4,
          maxLines: null,
          textStyle: AppTypography.bodyMedium.copyWith(
            fontWeight: FontWeight.w400,
            fontSize: 14,
            height: 20 / 14,
            letterSpacing: 0,
          ),
        ),
      ],
    );
  }
}
