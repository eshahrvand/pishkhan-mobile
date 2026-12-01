import 'package:avp_ui/avp_ui.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pishkhan_mobile/core/enums/request_status.dart';
import 'package:pishkhan_mobile/generated/l10n.dart';
import 'package:pishkhan_mobile/shared/widgets/request_terms_consent.dart';

import '../cubit/continuous_support_cubit.dart';

class ContinuousFooter extends StatelessWidget {
  const ContinuousFooter({super.key, required this.state});
  final ContinuousSupportState state;
  @override
  Widget build(BuildContext context) {
    final cubit = context.read<ContinuousSupportCubit>();
    return Theme(
      data: Theme.of(context).copyWith(
        extensions: [
          ...Theme.of(context).extensions.values
              .where((extension) => extension is! AppColorScheme),
          context.colors.copyWith(textDisabled: AppPalette.gray300),
        ],
      ),
      child: state.step == ContinuousStep.review
          ? AbsorbPointer(
              absorbing:
                  state.submissionStatus == RequestStatus.loading ||
                  state.submissionStatus == RequestStatus.success,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: RequestTermsConsent(
                      termsAccepted: state.termsAccepted,
                      onTermsChanged: cubit.updateTermsAcceptance,
                      onTermsRequested: cubit.requestTerms,
                      termsLabel: S.current.loanDeferralTerms,
                      termsPrompt: S.current.loanDeferralTermsPrompt,
                    ),
                  ),
                  const SizedBox(height: 16),
                  ColoredBox(
                    color: Colors.white,
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                      child: SizedBox(
                        width: double.infinity,
                        child: AppButton(
                          label: S.current.loanCorrectionSubmit,
                          size: AppButtonSize.lg,
                          isLoading:
                              state.submissionStatus == RequestStatus.loading,
                          isActive: state.canSubmit,
                          onPressed: cubit.submitRequest,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            )
          : ColoredBox(
              color: Colors.white,
              child: Padding(
                padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                child: SizedBox(
                  width: double.infinity,
                  child: AppButton(
                    label: S.current.loanRequestNext,
                    size: AppButtonSize.lg,
                    isActive:
                        state.canContinue &&
                        state.inquiryStatus != RequestStatus.loading,
                    onPressed: cubit.continueStep,
                  ),
                ),
              ),
            ),
    );
  }
}
