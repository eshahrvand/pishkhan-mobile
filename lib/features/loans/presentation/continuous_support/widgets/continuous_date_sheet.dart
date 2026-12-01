import 'package:avp_ui/avp_ui.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pishkhan_mobile/generated/l10n.dart';
import 'package:pishkhan_mobile/shared/widgets/app_bottom_sheet_header.dart';
import 'package:pishkhan_mobile/shared/widgets/certificate_fields.dart';

import '../cubit/continuous_support_cubit.dart';

class ContinuousDateSheet extends StatelessWidget {
  const ContinuousDateSheet({super.key});
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ContinuousSupportCubit, ContinuousSupportState>(
      builder: (context, state) {
        return Padding(
          padding: EdgeInsets.only(
            bottom: MediaQuery.viewInsetsOf(context).bottom,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              AppBottomSheetHeader(
                title: S.current.walletDateSelection,
                showLeftAction: false,
                showRightIcon: false,
              ),
              Padding(
                padding: const EdgeInsets.all(20),
                child: CertificateInput(
                  label: S.current.continuousStartDate,
                  hint: 'YYYY/MM/DD',
                  value: state.dateDraftInput,
                  latin: true,
                  maxLength: 10,
                  errorText: state.isDateDraftError
                      ? S.current.walletDateInvalid
                      : null,
                  onChanged: context
                      .read<ContinuousSupportCubit>()
                      .updateDateDraft,
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
                child: Row(
                  children: [
                    Expanded(
                      child: AppButton(
                        label: S.current.supporterCancel,
                        variant: AppButtonVariant.secondaryGray,
                        onPressed: () => Navigator.of(context).pop(),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: AppButton(
                        label: S.current.continuousApply,
                        isActive: state.canConfirmDate,
                        onPressed: context
                            .read<ContinuousSupportCubit>()
                            .applyStartDate,
                      ),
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
