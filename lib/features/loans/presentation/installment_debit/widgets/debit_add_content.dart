import 'package:avp_ui/avp_ui.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pishkhan_mobile/core/config/constant.dart';
import 'package:pishkhan_mobile/core/enums/request_status.dart';
import 'package:pishkhan_mobile/generated/l10n.dart';
import 'package:pishkhan_mobile/shared/widgets/certificate_fields.dart';

import '../../../domain/entities/installment_debit.dart';
import '../../request/widgets/loan_value_row.dart';
import '../cubit/installment_debit_cubit.dart';

class DebitAddContent extends StatelessWidget {
  const DebitAddContent({
    super.key,
    required this.state,
    required this.controller,
  });
  final InstallmentDebitState state;
  final ScrollController controller;
  @override
  Widget build(BuildContext context) {
    final cubit = context.read<InstallmentDebitCubit>();
    return SingleChildScrollView(
      controller: controller,
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 76),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            S.current.debitAddIntro,
            style: AppTypography.bodyMedium.copyWith(
              fontWeight: FontWeight.w500,
              height: 20 / 14,
              letterSpacing: 0,
            ),
          ),
          const SizedBox(height: 16),
          const AvpImage(
            image: '${AppConstants.baseImage}installment_add_section.png',
            width: double.infinity,
            height: 1,
            fit: BoxFit.fill,
          ),
          const SizedBox(height: 16),
          CertificateInput(
            label: S.current.debitLoanNumberRequired,
            hint: S.current.debitLoanNumberHint,
            value: state.loanNumber,
            latin: true,
            enabled: state.inquiryStatus != RequestStatus.loading,
            errorText: state.isLoanNumberError
                ? S.current.debitLoanNumberInvalid
                : null,
            onChanged: cubit.updateLoanNumber,
            addonEnd: state.loanNumber.isEmpty
                ? null
                : SizedBox.square(
                    dimension: 20,
                    child: AppButton(
                      variant: AppButtonVariant.text,
                      horizontalPadding: 0,
                      tooltip: S.current.debitClearLoanNumber,
                      isActive: state.inquiryStatus != RequestStatus.loading,
                      onPressed: cubit.clearLoanNumber,
                      icon: const AvpImage(
                        image:
                            '${AppConstants.baseImage}loan_request_clear.svg',
                        width: 20,
                        height: 20,
                      ),
                    ),
                  ),
          ),
          const SizedBox(height: 20),
          CertificateInput(
            label: S.current.debitNationalIdRequired,
            hint: S.current.debitNationalIdHint,
            value: state.nationalId,
            latin: true,
            numeric: true,
            maxLength: 10,
            enabled: state.inquiryStatus != RequestStatus.loading,
            errorText: state.isNationalIdError
                ? S.current.supporterNationalIdInvalid
                : null,
            onChanged: cubit.updateNationalId,
            addonEnd: state.nationalId.isEmpty
                ? null
                : SizedBox.square(
                    dimension: 20,
                    child: AppButton(
                      variant: AppButtonVariant.text,
                      horizontalPadding: 0,
                      tooltip: S.current.debitClearNationalId,
                      isActive: state.inquiryStatus != RequestStatus.loading,
                      onPressed: cubit.clearNationalId,
                      icon: const AvpImage(
                        image:
                            '${AppConstants.baseImage}loan_request_clear.svg',
                        width: 20,
                        height: 20,
                      ),
                    ),
                  ),
          ),
          const SizedBox(height: 16),
          if (state.inquiry == null || state.requiresNewInquiry)
            Align(
              alignment: AlignmentDirectional.centerStart,
              child: AppButton(
                label: S.current.debitInquire,
                variant: AppButtonVariant.secondaryColor,
                isLoading: state.inquiryStatus == RequestStatus.loading,
                isActive: state.canInquire,
                onPressed: cubit.inquireLoan,
              ),
            )
          else ...[
            LoanValueRow(
              label: S.current.debitBorrowerLabel,
              value: state.inquiry!.loan.borrowerName,
              height: 44,
              bordered: false,
              backgroundColor: AppPalette.warning50,
              valueFontSize: 14,
            ),
            const SizedBox(height: 16),
            const AvpImage(
              image: '${AppConstants.baseImage}card_features_separator.png',
              width: double.infinity,
              height: 1,
              fit: BoxFit.fill,
            ),
            const SizedBox(height: 16),
            if (state.inquiry!.eligibleDeposits.isEmpty)
              Text(
                S.current.debitNoEligibleDeposits,
                style: AppTypography.bodyMedium,
              ),
            CertificateSelect<DebitDeposit>(
              label: S.current.debitFirstPriorityRequired,
              hint: S.current.debitFirstPriorityHint,
              value: state.firstDeposit,
              options: [
                for (final deposit in state.inquiry!.eligibleDeposits)
                  AppSelectOption(
                    value: deposit,
                    label: CurrencyFormatter.toPersianDigits(deposit.number),
                  ),
              ],
              onChanged: cubit.selectFirstDeposit,
            ),
            const SizedBox(height: 20),
            CertificateSelect<DebitDepositChoice>(
              label: S.current.debitSecondPriority,
              hint: S.current.debitSecondPriorityHint,
              value: state.secondChoice,
              options: [
                for (final choice in state.secondChoices)
                  AppSelectOption(
                    value: choice,
                    label: choice.deposit == null
                        ? S.current.debitNoSecondPriority
                        : CurrencyFormatter.toPersianDigits(
                            choice.deposit!.number,
                          ),
                  ),
              ],
              onChanged: cubit.selectSecondDeposit,
            ),
          ],
        ],
      ),
    );
  }
}
