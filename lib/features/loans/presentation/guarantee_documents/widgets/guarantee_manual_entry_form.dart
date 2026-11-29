import 'package:avp_ui/avp_ui.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pishkhan_mobile/core/config/constant.dart';
import 'package:pishkhan_mobile/generated/l10n.dart';

import '../../../domain/entities/guarantee_document.dart';
import '../../request/widgets/loan_radio_choice.dart';
import '../cubit/guarantee_documents_cubit.dart';

class GuaranteeManualEntryForm extends StatelessWidget {
  const GuaranteeManualEntryForm({super.key, required this.state});
  final GuaranteeDocumentsState state;
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Container(
          constraints: const BoxConstraints(minHeight: 44),
          alignment: AlignmentDirectional.centerStart,
          child: Wrap(
            spacing: 20,
            runSpacing: 12,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              Text(S.current.guaranteeType, style: AppTypography.bodyMedium),
              LoanRadioChoice(
                label: S.current.guaranteeElectronicCheque,
                selected:
                    state.manualType == GuaranteeDocumentType.electronicCheque,
                onPressed: () => context
                    .read<GuaranteeDocumentsCubit>()
                    .selectManualType(GuaranteeDocumentType.electronicCheque),
              ),
              LoanRadioChoice(
                label: S.current.guaranteeDigitalNote,
                selected: state.manualType == GuaranteeDocumentType.digitalNote,
                onPressed: () => context
                    .read<GuaranteeDocumentsCubit>()
                    .selectManualType(GuaranteeDocumentType.digitalNote),
              ),
            ],
          ),
        ),
        const SizedBox(height: 20),
        Text(
          state.manualType == GuaranteeDocumentType.electronicCheque
              ? S.current.guaranteeSayadLabel
              : S.current.guaranteeTreasuryLabel,
          style: AppTypography.bodySmall.copyWith(
            color: context.colors.textSecondary,
          ),
        ),
        const SizedBox(height: 8),
        AppTextField(
          value: state.identifier,
          normalizeDigits: true,
          keyboardType: TextInputType.number,
          textAlign: TextAlign.right,
          hintTextDirection: TextDirection.rtl,
          textDirection: TextDirection.ltr,
          textStyle: AppTypography.bodySmall,
          autocorrect: false,
          enableSuggestions: false,
          hintText: state.manualType == GuaranteeDocumentType.electronicCheque
              ? S.current.guaranteeSayadHint
              : S.current.guaranteeTreasuryHint,
          onChanged: context.read<GuaranteeDocumentsCubit>().updateIdentifier,
          onFocusLost: context
              .read<GuaranteeDocumentsCubit>()
              .validateIdentifier,
          errorText: state.isIdentifierError
              ? S.current.guaranteeIdentifierInvalid
              : null,
          suffixIcon: state.identifier.isEmpty
              ? null
              : AppButton(
                  tooltip: S.current.guaranteeClearIdentifier,
                  horizontalPadding: 0,
                  variant: AppButtonVariant.text,
                  onPressed: context
                      .read<GuaranteeDocumentsCubit>()
                      .clearIdentifier,
                  icon: const AvpImage(
                    image: '${AppConstants.baseImage}loan_guarantee_clear.svg',
                    width: 20,
                    height: 20,
                  ),
                ),
        ),
      ],
    );
  }
}
