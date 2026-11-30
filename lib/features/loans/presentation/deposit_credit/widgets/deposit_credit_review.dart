import 'package:avp_ui/avp_ui.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pishkhan_mobile/core/config/constant.dart';
import 'package:pishkhan_mobile/generated/l10n.dart';

import '../cubit/deposit_credit_cubit.dart';
import '../../request/widgets/loan_money.dart';
import 'deposit_credit_labels.dart';

class DepositCreditReview extends StatelessWidget {
  const DepositCreditReview({super.key, required this.state});
  final DepositCreditState state;
  @override
  Widget build(BuildContext context) {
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
              Row(
                children: [
                  Expanded(
                    child: Text(
                      S.current.depositCreditDestinationLabel,
                      style: AppTypography.bodySmall,
                    ),
                  ),
                  Text(
                    state.destination!.number,
                    textDirection: TextDirection.ltr,
                    style: AppTypography.bodySmall.copyWith(
                      fontWeight: FontWeight.w500,
                      letterSpacing: 0,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    child: Text(
                      S.current.depositCreditTypeLabel,
                      style: AppTypography.bodySmall,
                    ),
                  ),
                  AppBadge(
                    label: creditDepositTypeLabel(state.destination!.type),
                    color: AppBadgeColor.primary,
                    background: AppBadgeBackground.outlined,
                    corner: AppBadgeCorner.rounded,
                  ),
                ],
              ),
              const SizedBox(height: 12),
              const AvpImage(
                image:
                    '${AppConstants.baseImage}deposit_credit_review_divider.svg',
                width: double.infinity,
                height: .5,
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    child: Text(
                      S.current.depositCreditTotalTransfer,
                      style: AppTypography.bodySmall,
                    ),
                  ),
                  LoanMoney(
                    amountRial: state.totalRial,
                    color: context.colors.primary,
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                    unitSize: 18,
                  ),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        Material(
          color: AppPalette.brand50,
          borderRadius: AppRadius.borderSm,
          child: InkWell(
            onTap: context.read<DepositCreditCubit>().requestSources,
            hoverColor: Colors.transparent,
            highlightColor: Colors.transparent,
            splashFactory: NoSplash.splashFactory,
            borderRadius: AppRadius.borderSm,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      S.current.depositCreditSourceDetails,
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
          onChanged: context.read<DepositCreditCubit>().updateDescription,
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
