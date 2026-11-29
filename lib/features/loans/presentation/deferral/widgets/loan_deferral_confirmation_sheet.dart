import 'package:avp_ui/avp_ui.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pishkhan_mobile/core/enums/request_status.dart';
import 'package:pishkhan_mobile/generated/l10n.dart';
import 'package:pishkhan_mobile/shared/widgets/app_bottom_sheet_header.dart';

import '../cubit/loan_deferral_cubit.dart';

class LoanDeferralConfirmationSheet extends StatelessWidget {
  const LoanDeferralConfirmationSheet({super.key});
  void _closeOnSuccess(BuildContext context, LoanDeferralState state) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (context.mounted) Navigator.of(context).pop(true);
    });
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<LoanDeferralCubit, LoanDeferralState>(
      listenWhen: (previous, current) =>
          previous.submissionStatus != current.submissionStatus &&
          current.submissionStatus == RequestStatus.success,
      listener: _closeOnSuccess,
      builder: (context, state) => PopScope(
        canPop: state.submissionStatus != RequestStatus.loading,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const AppBottomSheetHeader(
              type: AppBottomSheetHeaderType.handleOnly,
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 20, 20, 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(
                    S.current.loanDeferralConsentTitle,
                    style: AppTypography.titleSmall,
                  ),
                  const SizedBox(height: 20),
                  Text(
                    S.current.loanDeferralConsent(
                      state.catalog!.borrowerName,
                      state.catalog!.nationalId,
                      state.confirmedRequest!.loan.number,
                      '${state.confirmedRequest!.maximumInstallments}',
                    ),
                    textAlign: TextAlign.justify,
                    style: AppTypography.bodyMedium.copyWith(
                      height: 20 / 14,
                      fontWeight: FontWeight.w400,
                      letterSpacing: 0,
                    ),
                  ),
                  const SizedBox(height: 32),
                  Row(
                    children: [
                      Expanded(
                        flex: 120,
                        child: AppButton(
                          label: S.current.loanDeferralCancel,
                          variant: AppButtonVariant.secondaryGray,
                          constrainLabel: true,
                          horizontalPadding: 8,
                          size: AppButtonSize.lg,
                          isActive:
                              state.submissionStatus != RequestStatus.loading,
                          onPressed: () => Navigator.of(context).pop(false),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        flex: 203,
                        child: AppButton(
                          label: S.current.loanDeferralConfirm,
                          horizontalPadding: 8,
                          constrainLabel: true,
                          size: AppButtonSize.lg,
                          isLoading:
                              state.submissionStatus == RequestStatus.loading,
                          onPressed: context
                              .read<LoanDeferralCubit>()
                              .submitDeferral,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
