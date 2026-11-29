import 'package:pishkhan_mobile/core/config/constant.dart';
import 'package:avp_ui/avp_ui.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pishkhan_mobile/core/enums/request_status.dart';
import 'package:pishkhan_mobile/generated/l10n.dart';

import '../../../domain/entities/loan_application.dart';
import '../cubit/loan_request_cubit.dart';
import 'loan_repayment_choices.dart';
import 'loan_amount_controls.dart';
import 'loan_credit_balance.dart';
import 'loan_payment_summary.dart';
import 'loan_credit_status.dart';

class LoanAssessment extends StatelessWidget {
  const LoanAssessment({super.key, required this.state});
  final LoanRequestState state;
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (state.isEstimateEntry) ...[
          Text(
            S.current.loanEstimateLimit,
            style: AppTypography.labelLarge.copyWith(
              color: context.colors.textSecondary,
              letterSpacing: 0,
            ),
          ),
          const SizedBox(height: 20),
        ],
        AppSelect<LoanDeposit>(
          label: state.isEstimateEntry
              ? S.current.loanEstimateDeposit
              : S.current.loanRequestDeposit,
          hintText: state.isEstimateEntry
              ? S.current.loanEstimateDepositHint
              : S.current.loanRequestDepositHint,
          labelSpacing: 8,
          textStyle: AppTypography.bodyMedium.copyWith(
            fontWeight: FontWeight.w400,
            letterSpacing: 0,
            color: state.isEstimateEntry && state.deposit == null
                ? context.colors.textDisabled
                : context.colors.textPrimary,
          ),
          labelStyle: AppTypography.bodySmall.copyWith(
            fontWeight: FontWeight.w500,
            letterSpacing: 0,
          ),
          trailing: const AvpImage(
            image: '${AppConstants.baseImage}loan_request_select_chevron.svg',
            width: 20,
            height: 20,
          ),
          value: state.deposit,
          options: [
            for (final deposit in state.catalog!.deposits)
              AppSelectOption(
                value: deposit,
                label: '\u2066${deposit.number}\u2069',
              ),
          ],
          onChanged: (value) {
            context.read<LoanRequestCubit>().selectDeposit(value);
          },
        ),
        if (state.deposit != null || state.isEstimateEntry) ...[
          const SizedBox(height: 20),
          SizedBox(
            height: 44,
            child: Row(
              children: [
                Text(
                  S.current.loanRequestRepayment,
                  style: AppTypography.bodyMedium.copyWith(
                    fontWeight: FontWeight.w500,
                    color: AppPalette.gray700,
                    letterSpacing: 0,
                  ),
                ),
                const SizedBox(width: 20),
                Expanded(
                  child: LoanRepaymentChoices(
                    value: state.isEstimateEntry && !state.isRepaymentSelected
                        ? null
                        : state.repayment,
                    first: LoanRepayment.installments,
                    second: LoanRepayment.lumpSum,
                    firstLabel: S.current.loanRequestInstallments,
                    secondLabel: S.current.loanRequestLumpSum,
                    onChanged: (value) {
                      context.read<LoanRequestCubit>().selectRepayment(value);
                    },
                  ),
                ),
              ],
            ),
          ),
        ],
        if (state.assessment != null) ...[
          const SizedBox(height: 20),
          if (state.isEstimateEntry) ...[
            LoanCreditBalance(
              assessment: state.assessment!,
              compact: !state.isAdvancedEstimate,
            ),
            const SizedBox(height: 20),
          ],
          const SizedBox(
            height: 0,
            child: OverflowBox(
              minHeight: 1,
              maxHeight: 1,
              child: AvpImage(
                image: '${AppConstants.baseImage}loan_request_divider.svg',
                height: 1,
                fit: BoxFit.fill,
              ),
            ),
          ),
          const SizedBox(height: 20),
          if (!state.isEstimateEntry) ...[
            LoanCreditBalance(assessment: state.assessment!),
            const SizedBox(height: 20),
          ],
          if (state.isEstimateEntry) ...[
            Row(
              children: [
                AppToggle(
                  value: state.isAdvancedEstimate,
                  appearance: AppToggleAppearance.issuance,
                  onChanged: context
                      .read<LoanRequestCubit>()
                      .updateAdvancedEstimate,
                ),
                const SizedBox(width: 8),
                Flexible(
                  child: Text(
                    S.current.loanEstimateAdvanced,
                    style: AppTypography.titleSmall.copyWith(letterSpacing: 0),
                  ),
                ),
                const SizedBox(width: 4),
                InkWell(
                  onTap: context.read<LoanRequestCubit>().requestEstimateGuide,
                  child: AvpImage(
                    image: '${AppConstants.baseImage}loan_estimate_info.svg',
                    width: 16,
                    height: 16,
                    semanticsLabel: S.current.loanEstimateGuideTitle,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),
          ],
          LoanAmountControls(
            amountRial: state.amountRial,
            months: state.months,
            monthsLabel: state.isEstimateEntry
                ? S.current.loanEstimateMonths
                : null,
            minimumRial: state.catalog!.minimumRial,
            maximumRial: state.maximumRial,
            minimumMonths: state.minimumMonths,
            maximumMonths: state.maximumMonths,
            amountPosition: state.amountPosition!,
            monthsPosition: state.monthsPosition!,
            assessment: state.assessment!,
            showCreditBands: !state.isEstimateEntry || state.isAdvancedEstimate,
            onAmountChanged: context.read<LoanRequestCubit>().updateAmount,
            onMonthsChanged: context.read<LoanRequestCubit>().updateMonths,
          ),
          const SizedBox(height: 20),
          SizedBox(
            height: 4,
            child: state.quoteStatus == RequestStatus.loading
                ? const LinearProgressIndicator()
                : null,
          ),
          if (state.quoteStatus == RequestStatus.failure)
            AppButton(
              label: S.current.dashboardRetry,
              onPressed: context.read<LoanRequestCubit>().fetchQuote,
            ),
          LoanPaymentSummary(
            repayment: state.repayment,
            assessment: state.assessment!,
            isActive: state.quoteStatus == RequestStatus.success,
            onInstallmentsPressed: context
                .read<LoanRequestCubit>()
                .requestInstallments,
          ),
          if (!state.isEstimateEntry || state.isAdvancedEstimate) ...[
            const SizedBox(height: 16),
            IgnorePointer(
              ignoring: state.quoteStatus != RequestStatus.success,
              child: ExcludeSemantics(
                excluding: state.quoteStatus != RequestStatus.success,
                child: LoanCreditStatus(state: state),
              ),
            ),
          ],
        ],
      ],
    );
  }
}
