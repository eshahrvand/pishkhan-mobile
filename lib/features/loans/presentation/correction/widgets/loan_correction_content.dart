import '../../shared/widgets/loan_empty_documents_illustration.dart';

import 'package:avp_ui/avp_ui.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pishkhan_mobile/core/config/constant.dart';
import 'package:pishkhan_mobile/core/enums/request_status.dart';
import 'package:pishkhan_mobile/generated/l10n.dart';

import '../cubit/loan_correction_cubit.dart';
import 'loan_correction_card.dart';

class LoanCorrectionContent extends StatelessWidget {
  const LoanCorrectionContent({super.key, required this.state});
  final LoanCorrectionState state;
  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 76),
      children: [
        Text(
          S.current.loanCorrectionIntro,
          textAlign: TextAlign.right,
          style: AppTypography.bodyMedium.copyWith(
            height: 20 / 14,
            fontWeight: FontWeight.w500,
            letterSpacing: 0,
            color: context.colors.textPrimary,
          ),
        ),
        const SizedBox(height: 20),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
          child: Row(
            children: [
              const AvpImage(
                image: '${AppConstants.baseImage}loan_correction_info.svg',
                width: 20,
                height: 20,
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  S.current.loanCorrectionCondition,
                  style: AppTypography.bodySmall.copyWith(
                    height: 18 / 12,
                    fontWeight: FontWeight.w500,
                    letterSpacing: 0,
                    color: context.colors.textSecondary,
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 20),
        const AvpImage(
          image: '${AppConstants.baseImage}loan_correction_section_divider.svg',
          width: double.infinity,
          height: 1,
        ),
        const SizedBox(height: 20),
        if (state.catalogStatus == RequestStatus.loading)
          const Center(child: CircularProgressIndicator()),
        if (state.catalogStatus == RequestStatus.failure)
          AppButton(
            label: S.current.loanDeferralRetry,
            onPressed: context.read<LoanCorrectionCubit>().fetchPayments,
          ),
        if (state.catalogStatus == RequestStatus.success &&
            state.catalog!.payments.isEmpty)
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 10),
            child: Column(
              children: [
                const LoanEmptyDocumentsIllustration(),
                const SizedBox(height: 10),
                Text(
                  S.current.loanCorrectionEmpty,
                  textAlign: TextAlign.center,
                  style: AppTypography.bodySmall.copyWith(
                    fontWeight: FontWeight.w500,
                    letterSpacing: 0,
                  ),
                ),
              ],
            ),
          ),
        for (final payment in state.catalog?.payments ?? []) ...[
          LoanCorrectionCard(
            payment: payment,
            selected: state.selectedPayments.contains(payment),
            onSelected: () =>
                context.read<LoanCorrectionCubit>().togglePayment(payment),
            onDetails: () =>
                context.read<LoanCorrectionCubit>().requestDetails(payment),
          ),
          const SizedBox(height: 12),
        ],
      ],
    );
  }
}
