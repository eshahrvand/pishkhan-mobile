import 'package:avp_ui/avp_ui.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pishkhan_mobile/core/config/constant.dart';
import 'package:pishkhan_mobile/core/enums/request_status.dart';
import 'package:pishkhan_mobile/generated/l10n.dart';
import 'package:pishkhan_mobile/shared/widgets/certificate_fields.dart';

import '../../../domain/entities/deposit_credit.dart';
import '../../request/widgets/loan_money.dart';
import '../../request/widgets/loan_value_row.dart';
import '../../request/widgets/loan_text_link.dart';
import '../cubit/supporter_cubit.dart';
import 'supporter_labels.dart';
import 'supporter_recipient_card.dart';
import 'supporter_review.dart';

class SupporterContent extends StatelessWidget {
  const SupporterContent({
    super.key,
    required this.state,
    required this.scrollController,
  });
  final SupporterState state;
  final ScrollController scrollController;
  @override
  Widget build(BuildContext context) {
    final cubit = context.read<SupporterCubit>();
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
            title: supporterStepTitle(state.step),
            supportingText: supporterStepNext(state.step),
          ),
          const SizedBox(height: 26),
          Text(
            supporterIntro(state.step),
            style: AppTypography.bodyMedium.copyWith(
              fontWeight: FontWeight.w500,
              height: 20 / 14,
              letterSpacing: 0,
            ),
          ),
          const SizedBox(height: 20),
          if (state.step == SupporterStep.source) ...[
            CertificateSelect<CreditDeposit>(
              label: S.current.supporterDeposit,
              hint: S.current.supporterDepositHint,
              value: state.source,
              options: [
                for (final deposit in state.catalog!.deposits)
                  AppSelectOption(value: deposit, label: deposit.number),
              ],
              onChanged: cubit.selectSource,
            ),
            if (state.source != null) ...[
              const SizedBox(height: 20),
              LoanValueRow(
                label: S.current.supporterAvailable,
                bordered: false,
                height: 44,
                valueContent: LoanMoney(
                  amountRial: state.source!.creditRial,
                  fontSize: 12,
                  unitSize: 18,
                ),
              ),
            ],
          ],
          if (state.step == SupporterStep.recipients) ...[
            if (state.recipients.isEmpty) ...[
              AppButton(
                label: S.current.supporterManual,
                constrainLabel: true,
                size: AppButtonSize.lg,
                isActive: state.canAddRecipient,
                trailingIcon: const AvpImage(
                  image: '${AppConstants.baseImage}supporter_plus.svg',
                  width: 20,
                  height: 20,
                ),
                onPressed: cubit.requestManualRecipient,
              ),
              const SizedBox(height: 12),
              AppButton(
                label: S.current.supporterCsv,
                constrainLabel: true,
                variant: AppButtonVariant.outline,
                size: AppButtonSize.lg,
                isActive: state.canAddRecipient,
                trailingIcon: const AvpImage(
                  image: '${AppConstants.baseImage}onsite_transfer_upload.svg',
                  width: 20,
                  height: 20,
                ),
                onPressed: cubit.requestCsvUpload,
              ),
              const SizedBox(height: 20),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 10,
                ),
                decoration: BoxDecoration(
                  color: context.colors.surface,
                  borderRadius: AppRadius.borderSm,
                ),
                child: Row(
                  children: [
                    const AvpImage(
                      image:
                          '${AppConstants.baseImage}loan_correction_info.svg',
                      width: 20,
                      height: 20,
                    ),
                    const SizedBox(width: 4),
                    Expanded(
                      child: Text(
                        S.current.supporterTemplateHint,
                        style: AppTypography.bodySmall,
                      ),
                    ),
                    const SizedBox(width: 4),
                    SizedBox(
                      height: 24,
                      child: AppButton(
                        label: S.current.supporterTemplate,
                        variant: AppButtonVariant.text,
                        horizontalPadding: 0,
                        labelStyle: AppTypography.bodySmall.copyWith(
                          color: context.colors.primary,
                          fontWeight: FontWeight.w500,
                          letterSpacing: 0,
                        ),
                        isLoading:
                            state.templateStatus == RequestStatus.loading,
                        onPressed: cubit.requestTemplate,
                      ),
                    ),
                  ],
                ),
              ),
            ] else ...[
              for (var index = 0; index < state.recipients.length; index++) ...[
                SupporterRecipientCard(
                  recipient: state.recipients[index],
                  onEdit: () =>
                      cubit.requestEditRecipient(state.recipients[index]),
                  onDelete: () =>
                      cubit.requestDeleteRecipient(state.recipients[index]),
                ),
                const SizedBox(height: 12),
              ],
              LoanValueRow(
                label: S.current.supporterRemaining,
                bordered: false,
                backgroundColor: AppPalette.warning50,
                height: 44,
                valueContent: LoanMoney(
                  amountRial: state.remainingRial,
                  fontSize: 12,
                  unitSize: 18,
                ),
              ),
              const SizedBox(height: 12),
              LoanTextLink(
                label: S.current.supporterAddNew,
                isActive: state.canAddRecipient,
                onPressed: cubit.requestManualRecipient,
                showArrow: false,
                trailingIcon: AvpImage(
                  image: '${AppConstants.baseImage}supporter_plus.svg',
                  color: context.colors.primary,
                  width: 20,
                  height: 20,
                ),
              ),
            ],
          ],
          if (state.step == SupporterStep.review) SupporterReview(state: state),
        ],
      ),
    );
  }
}
