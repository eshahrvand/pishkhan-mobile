import 'package:avp_ui/avp_ui.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pishkhan_mobile/core/enums/request_status.dart';
import 'package:pishkhan_mobile/generated/l10n.dart';
import 'package:pishkhan_mobile/shared/widgets/deposit_request_footer.dart';

import '../cubit/installment_debit_cubit.dart';

class DebitFooter extends StatelessWidget {
  const DebitFooter({super.key, required this.state});
  final InstallmentDebitState state;
  @override
  Widget build(BuildContext context) {
    final cubit = context.read<InstallmentDebitCubit>();
    return Theme(
      data: Theme.of(context).copyWith(
        extensions: [
          ...Theme.of(context).extensions.values
              .where((extension) => extension is! AppColorScheme),
          context.colors.copyWith(textDisabled: AppPalette.gray300),
        ],
      ),
      child: switch (state.step) {
        DebitStep.edit => AbsorbPointer(
          absorbing: state.priorityStatus == RequestStatus.loading,
          child: DepositRequestFooter(
            termsAccepted: state.termsAccepted,
            onTermsChanged: cubit.updateTermsAcceptance,
            onTermsRequested: cubit.requestTerms,
            onSubmit: cubit.submitPriority,
            isLoading: state.priorityStatus == RequestStatus.loading,
            isActive: state.canSubmit,
            submitLabel: S.current.debitSubmitChanges,
            termsLabel: S.current.loanDeferralTerms,
            termsPrompt: S.current.loanDeferralTermsPrompt,
            bottomPadding: 14,
            disabledAppearance: AppButtonDisabledAppearance.standard,
          ),
        ),
        DebitStep.add => AbsorbPointer(
          absorbing:
              state.backingStatus == RequestStatus.loading ||
              state.inquiryStatus == RequestStatus.loading,
          child: DepositRequestFooter(
            termsAccepted: state.termsAccepted,
            onTermsChanged: cubit.updateTermsAcceptance,
            onTermsRequested: cubit.requestTerms,
            onSubmit: cubit.submitBacking,
            isLoading: state.backingStatus == RequestStatus.loading,
            isActive: state.canSubmit,
            submitLabel: S.current.loanCorrectionSubmit,
            termsLabel: S.current.loanDeferralTerms,
            termsPrompt: S.current.loanDeferralTermsPrompt,
            bottomPadding: 14,
            disabledAppearance: AppButtonDisabledAppearance.standard,
          ),
        ),
        DebitStep.details => Padding(
          padding: const EdgeInsets.fromLTRB(16, 0, 16, 14),
          child: SizedBox(
            width: double.infinity,
            child: AppButton(
              label: S.current.debitEditPriority,
              size: AppButtonSize.lg,
              isActive: state.selectedLoan!.canEditPriority,
              onPressed: cubit.beginEdit,
            ),
          ),
        ),
        DebitStep.overview => Padding(
          padding: const EdgeInsets.fromLTRB(16, 0, 16, 14),
          child: SizedBox(
            width: double.infinity,
            child: AppButton(
              label: S.current.debitAddAction,
              size: AppButtonSize.lg,
              isActive: state.catalogStatus == RequestStatus.success,
              onPressed: cubit.requestAdd,
            ),
          ),
        ),
      },
    );
  }
}
