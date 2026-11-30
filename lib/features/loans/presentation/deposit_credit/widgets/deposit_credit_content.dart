import 'package:avp_ui/avp_ui.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pishkhan_mobile/core/config/constant.dart';
import 'package:pishkhan_mobile/core/enums/request_status.dart';
import 'package:pishkhan_mobile/generated/l10n.dart';

import '../cubit/deposit_credit_cubit.dart';
import '../../request/widgets/loan_money.dart';
import '../../request/widgets/loan_value_row.dart';
import 'deposit_credit_card.dart';
import 'deposit_credit_labels.dart';
import 'deposit_credit_review.dart';

class DepositCreditContent extends StatelessWidget {
  const DepositCreditContent({
    super.key,
    required this.state,
    required this.scrollController,
  });
  final DepositCreditState state;
  final ScrollController scrollController;
  @override
  Widget build(BuildContext context) {
    final cubit = context.read<DepositCreditCubit>();
    if (state.catalogStatus != RequestStatus.success) {
      return Center(
        child: AppButton(
          label: state.catalogStatus == RequestStatus.failure
              ? S.current.dashboardRetry
              : S.current.dashboardLoading,
          isLoading: state.catalogStatus == RequestStatus.loading,
          onPressed: cubit.fetchDeposits,
        ),
      );
    }
    return SingleChildScrollView(
      controller: scrollController,
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 88),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          AppStepper(
            currentStep: state.step.index + 1,
            totalSteps: 3,
            title: depositCreditStepTitle(state.step),
            supportingText: depositCreditStepNext(state.step),
          ),
          const SizedBox(height: 26),
          Text(
            depositCreditIntro(state.step),
            style: AppTypography.bodyMedium.copyWith(
              fontWeight: FontWeight.w500,
              height: 20 / 14,
              letterSpacing: 0,
            ),
          ),
          const SizedBox(height: 20),
          if (state.step == DepositCreditStep.destination) ...[
            if (state.catalog!.deposits.isEmpty)
              Text(
                S.current.depositCreditEmpty,
                style: AppTypography.bodyMedium,
              ),
            for (
              var index = 0;
              index < state.catalog!.deposits.length;
              index++
            ) ...[
              DepositCreditCard(
                deposit: state.catalog!.deposits[index],
                selected: state.destination == state.catalog!.deposits[index],
                onSelected: () =>
                    cubit.selectDestination(state.catalog!.deposits[index]),
              ),
              if (index < state.catalog!.deposits.length - 1)
                const SizedBox(height: 12),
            ],
          ],
          if (state.step == DepositCreditStep.sources) ...[
            LoanValueRow(
              label: S.current.depositCreditSelectedTotal,
              bordered: false,
              backgroundColor: AppPalette.warning50,
              height: 44,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              icon: '${AppConstants.baseImage}loan_request_money.svg',
              valueContent: state.allocations.isEmpty
                  ? Text(
                      S.current.depositCreditNoAmount,
                      style: AppTypography.bodySmall,
                    )
                  : LoanMoney(
                      amountRial: state.totalRial,
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                      unitSize: 18,
                    ),
            ),
            const SizedBox(height: 20),
            const AvpImage(
              image:
                  '${AppConstants.baseImage}deposit_credit_section_divider.svg',
              width: double.infinity,
              height: 1,
            ),
            const SizedBox(height: 20),
            Row(
              children: [
                AppToggle(
                  value: state.allSourcesSelected,
                  size: AppToggleSize.sm,
                  onChanged: cubit.toggleAllSources,
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    S.current.depositCreditTransferAll,
                    style: AppTypography.bodyMedium.copyWith(
                      fontWeight: FontWeight.w600,
                      letterSpacing: 0,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),
            if (state.sourceDeposits.isEmpty)
              Text(
                S.current.depositCreditNoSources,
                style: AppTypography.bodyMedium,
              ),
            for (
              var index = 0;
              index < state.sourceDeposits.length;
              index++
            ) ...[
              DepositCreditCard(
                deposit: state.sourceDeposits[index],
                multiple: true,
                selected: state.allocations.any(
                  (item) => item.deposit == state.sourceDeposits[index],
                ),
                allocation: state.allocations
                    .where(
                      (item) => item.deposit == state.sourceDeposits[index],
                    )
                    .firstOrNull,
                minimumRial: state.catalog!.minimumRial,
                onSelected: () =>
                    cubit.toggleSource(state.sourceDeposits[index]),
                onAmountChanged: (position) => cubit.updateSourceAmount(
                  state.sourceDeposits[index],
                  position,
                ),
              ),
              if (index < state.sourceDeposits.length - 1)
                const SizedBox(height: 12),
            ],
          ],
          if (state.step == DepositCreditStep.review)
            DepositCreditReview(state: state),
        ],
      ),
    );
  }
}
