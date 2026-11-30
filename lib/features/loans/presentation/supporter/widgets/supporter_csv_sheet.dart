import 'package:avp_ui/avp_ui.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pishkhan_mobile/core/enums/request_status.dart';
import 'package:pishkhan_mobile/generated/l10n.dart';
import 'package:pishkhan_mobile/shared/widgets/app_bottom_sheet_header.dart';
import 'package:pishkhan_mobile/shared/widgets/app_file_upload_base.dart';

import '../cubit/supporter_cubit.dart';

class SupporterCsvSheet extends StatelessWidget {
  const SupporterCsvSheet({super.key});
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SupporterCubit, SupporterState>(
      builder: (context, state) {
        final cubit = context.read<SupporterCubit>();
        return PopScope(
          canPop:
              state.importStatus != RequestStatus.loading &&
              state.csvReadStatus != RequestStatus.loading,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              AppBottomSheetHeader(
                title: S.current.supporterCsvTitle,
                showLeftAction: false,
                showRightIcon: false,
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 20, 20, 24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    AbsorbPointer(
                      absorbing:
                          state.importStatus == RequestStatus.loading ||
                          state.csvReadStatus == RequestStatus.loading &&
                              state.csvName == null,
                      child: AppFileUploadBase(
                        state: state.csvName == null
                            ? AppFileUploadState.empty
                            : state.csvReadStatus == RequestStatus.loading
                            ? AppFileUploadState.uploading
                            : state.canReviewCsv
                            ? AppFileUploadState.uploaded
                            : AppFileUploadState.empty,
                        fileName: state.csvName ?? '',
                        fileSize:
                            '${(state.csvSizeBytes / 1024).toStringAsFixed(1)} KB',
                        progress: state.csvProgress,
                        onSelect: cubit.requestCsvPicker,
                        onDelete: cubit.clearCsv,
                        emptyPrompt: S.current.supporterUploadPrompt,
                        emptyAction: S.current.supporterUploadAction,
                        emptySuffix: S.current.supporterUploadSuffix,
                        fileRequirements: S.current.supporterCsvRequirements,
                      ),
                    ),
                    const SizedBox(height: 32),
                    Row(
                      children: [
                        Expanded(
                          child: AppButton(
                            label: S.current.supporterCancel,
                            variant: AppButtonVariant.secondaryGray,
                            size: AppButtonSize.lg,
                            isActive:
                                state.importStatus != RequestStatus.loading &&
                                state.csvReadStatus != RequestStatus.loading,
                            onPressed: () => Navigator.of(context).pop(),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: AppButton(
                            label: S.current.supporterReviewCsv,
                            size: AppButtonSize.lg,
                            isActive:
                                state.canReviewCsv &&
                                state.csvReadStatus != RequestStatus.loading,
                            isLoading:
                                state.importStatus == RequestStatus.loading,
                            onPressed: cubit.reviewCsv,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
