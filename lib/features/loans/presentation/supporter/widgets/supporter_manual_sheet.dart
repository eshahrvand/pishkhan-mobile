import 'package:avp_ui/avp_ui.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pishkhan_mobile/core/config/constant.dart';
import 'package:pishkhan_mobile/core/enums/request_status.dart';
import 'package:pishkhan_mobile/generated/l10n.dart';
import 'package:pishkhan_mobile/shared/widgets/app_bottom_sheet_header.dart';
import 'package:pishkhan_mobile/shared/widgets/certificate_fields.dart';

import '../cubit/supporter_cubit.dart';
import 'supporter_labels.dart';
import 'supporter_allocation_editor.dart';

class SupporterManualSheet extends StatelessWidget {
  const SupporterManualSheet({super.key});
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SupporterCubit, SupporterState>(
      builder: (context, state) {
        final cubit = context.read<SupporterCubit>();
        return PopScope(
          canPop: state.inquiryStatus != RequestStatus.loading,
          child: Padding(
            padding: EdgeInsets.only(
              bottom: MediaQuery.viewInsetsOf(context).bottom,
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                AppBottomSheetHeader(
                  title: state.editingRecipient == null
                      ? S.current.supporterRecipients
                      : S.current.supporterEdit,
                  showRightIcon: false,
                  showLeftAction: state.editingRecipient != null,
                  leftIcon: const AvpImage(
                    image: '${AppConstants.baseImage}supporter_trash.svg',
                    width: 20,
                    height: 20,
                  ),
                  onLeftAction: cubit.requestDeleteEditedRecipient,
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(20, 20, 20, 24),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      if (state.editorStep == SupporterEditorStep.identity) ...[
                        CertificateInput(
                          label: '${S.current.supporterAccount} *',
                          hint: S.current.supporterAccountHint,
                          value: state.recipientDeposit,
                          latin: true,
                          enabled: state.inquiryStatus != RequestStatus.loading,
                          errorText: state.isDepositError
                              ? supporterDepositError(state.depositIssue)
                              : null,
                          onChanged: cubit.updateRecipientDeposit,
                        ),
                        const SizedBox(height: 20),
                        CertificateInput(
                          label: '${S.current.supporterNationalId} *',
                          hint: S.current.supporterNationalIdHint,
                          value: state.recipientNationalId,
                          numeric: true,
                          latin: true,
                          maxLength: 10,
                          enabled: state.inquiryStatus != RequestStatus.loading,
                          errorText: state.isNationalIdError
                              ? S.current.supporterNationalIdInvalid
                              : null,
                          onChanged: cubit.updateRecipientNationalId,
                        ),
                      ] else ...[
                        SupporterAllocationEditor(state: state),
                      ],
                      const SizedBox(height: 32),
                      Row(
                        children: [
                          Expanded(
                            child: AppButton(
                              label: S.current.supporterCancel,
                              variant: AppButtonVariant.secondaryGray,
                              size: AppButtonSize.lg,
                              isActive:
                                  state.inquiryStatus != RequestStatus.loading,
                              onPressed: () => Navigator.of(context).pop(),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child:
                                state.editorStep == SupporterEditorStep.identity
                                ? AppButton(
                                    label: S.current.supporterInquire,
                                    size: AppButtonSize.lg,
                                    isActive: state.canInquire,
                                    isLoading:
                                        state.inquiryStatus ==
                                        RequestStatus.loading,
                                    onPressed: cubit.inquireRecipient,
                                  )
                                : AppButton(
                                    label: state.editingRecipient == null
                                        ? S.current.supporterSave
                                        : S.current.supporterSaveChanges,
                                    size: AppButtonSize.lg,
                                    constrainLabel: true,
                                    onPressed: cubit.commitRecipient,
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
      },
    );
  }
}
