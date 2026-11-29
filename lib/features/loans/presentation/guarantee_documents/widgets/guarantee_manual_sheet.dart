import 'package:avp_ui/avp_ui.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pishkhan_mobile/core/enums/request_status.dart';
import 'package:pishkhan_mobile/generated/l10n.dart';
import 'package:pishkhan_mobile/shared/widgets/app_bottom_sheet_header.dart';

import '../cubit/guarantee_documents_cubit.dart';
import 'guarantee_manual_entry_form.dart';
import 'guarantee_manual_review.dart';

class GuaranteeManualSheet extends StatelessWidget {
  const GuaranteeManualSheet({super.key});
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<GuaranteeDocumentsCubit, GuaranteeDocumentsState>(
      builder: (context, state) {
        return PopScope(
          canPop:
              state.inquiryStatus != RequestStatus.loading &&
              state.submissionStatus != RequestStatus.loading,
          child: Padding(
            padding: EdgeInsets.only(
              bottom: MediaQuery.viewInsetsOf(context).bottom,
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                AbsorbPointer(
                  absorbing:
                      state.inquiryStatus == RequestStatus.loading ||
                      state.submissionStatus == RequestStatus.loading,
                  child: AppBottomSheetHeader(
                    title: S.current.guaranteeManualTitle,
                    showRightIcon: false,
                    onLeftAction: () => Navigator.of(context).pop(),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(20, 20, 20, 32),
                  child: AbsorbPointer(
                    absorbing:
                        state.inquiryStatus == RequestStatus.loading ||
                        state.submissionStatus == RequestStatus.loading,
                    child: state.manualStep == GuaranteeManualStep.entry
                        ? GuaranteeManualEntryForm(state: state)
                        : GuaranteeManualReview(state: state),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
                  child: state.manualStep == GuaranteeManualStep.entry
                      ? Row(
                          children: [
                            Expanded(
                              child: AppButton(
                                label: S.current.loanDeferralCancel,
                                variant: AppButtonVariant.secondaryGray,
                                size: AppButtonSize.lg,
                                constrainLabel: true,
                                isActive:
                                    state.inquiryStatus !=
                                    RequestStatus.loading,
                                onPressed: () => Navigator.of(context).pop(),
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: AppButton(
                                label: S.current.guaranteeInquire,
                                size: AppButtonSize.lg,
                                constrainLabel: true,
                                horizontalPadding: 8,
                                isLoading:
                                    state.inquiryStatus ==
                                    RequestStatus.loading,
                                isActive: state.canInquire,
                                onPressed: context
                                    .read<GuaranteeDocumentsCubit>()
                                    .inquireDocument,
                              ),
                            ),
                          ],
                        )
                      : Row(
                          children: [
                            Expanded(
                              flex: 81,
                              child: AppButton(
                                label: S.current.backLabel,
                                variant: AppButtonVariant.secondaryGray,
                                size: AppButtonSize.lg,
                                constrainLabel: true,
                                horizontalPadding: 8,
                                isActive:
                                    state.submissionStatus !=
                                    RequestStatus.loading,
                                onPressed: context
                                    .read<GuaranteeDocumentsCubit>()
                                    .editManualDocument,
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              flex: 242,
                              child: AppButton(
                                label: S.current.guaranteeSubmitManual,
                                size: AppButtonSize.lg,
                                constrainLabel: true,
                                horizontalPadding: 8,
                                isLoading:
                                    state.submissionStatus ==
                                    RequestStatus.loading,
                                isActive: state.canSubmitManual,
                                onPressed: context
                                    .read<GuaranteeDocumentsCubit>()
                                    .submitManualDocument,
                              ),
                            ),
                          ],
                        ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
