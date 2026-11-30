import 'package:avp_ui/avp_ui.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pishkhan_mobile/core/enums/request_status.dart';
import 'package:pishkhan_mobile/generated/l10n.dart';
import 'package:pishkhan_mobile/shared/widgets/deposit_request_footer.dart';

import '../cubit/deposit_credit_cubit.dart';

class DepositCreditFooter extends StatelessWidget {
  const DepositCreditFooter({super.key, required this.state});
  final DepositCreditState state;
  @override
  Widget build(BuildContext context) {
    final cubit = context.read<DepositCreditCubit>();
    // Scope the reference's disabled text token to these buttons; existing
    // service footers retain their established appearance.
    return Theme(
      data: Theme.of(context).copyWith(
        extensions: [
          ...Theme.of(context).extensions.values
              .where((extension) => extension is! AppColorScheme),
          context.colors.copyWith(textDisabled: AppPalette.gray300),
        ],
      ),
      child: state.step == DepositCreditStep.review
          ? AbsorbPointer(
              absorbing:
                  state.submissionStatus == RequestStatus.loading ||
                  state.submissionStatus == RequestStatus.success,
              child: DepositRequestFooter(
                termsAccepted: state.termsAccepted,
                onTermsChanged: cubit.updateTermsAcceptance,
                onTermsRequested: cubit.requestTerms,
                termsLabel: S.current.loanDeferralTerms,
                termsPrompt: S.current.loanDeferralTermsPrompt,
                onSubmit: cubit.submitRequest,
                isLoading: state.submissionStatus == RequestStatus.loading,
                isActive: state.canSubmit,
                submitLabel: S.current.loanCorrectionSubmit,
                bottomPadding: 14,
                disabledAppearance: AppButtonDisabledAppearance.standard,
              ),
            )
          : Padding(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 14),
              child: SizedBox(
                width: double.infinity,
                child: AppButton(
                  label: state.step == DepositCreditStep.destination
                      ? S.current.depositCreditNext
                      : S.current.depositCreditContinue,
                  size: AppButtonSize.lg,
                  isActive: state.canContinue,
                  onPressed: cubit.continueStep,
                ),
              ),
            ),
    );
  }
}
