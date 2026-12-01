import 'package:avp_ui/avp_ui.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pishkhan_mobile/core/config/constant.dart';
import 'package:pishkhan_mobile/core/enums/request_status.dart';
import 'package:pishkhan_mobile/generated/l10n.dart';
import 'package:pishkhan_mobile/shared/widgets/certificate_fields.dart';

import '../../../domain/entities/continuous_support.dart';
import '../../../domain/entities/deposit_credit.dart';
import '../../request/widgets/loan_value_row.dart';
import '../cubit/continuous_support_cubit.dart';
import 'continuous_labels.dart';

class ContinuousIdentityForm extends StatelessWidget {
  const ContinuousIdentityForm({super.key, required this.state});
  final ContinuousSupportState state;
  @override
  Widget build(BuildContext context) {
    final cubit = context.read<ContinuousSupportCubit>();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          S.current.continuousIdentityIntro,
          style: AppTypography.bodyMedium.copyWith(
            fontWeight: FontWeight.w500,
            height: 20 / 14,
            letterSpacing: 0,
          ),
        ),
        const SizedBox(height: 20),
        CertificateSelect<CreditDeposit>(
          label: S.current.continuousSource,
          hint: S.current.continuousSourceHint,
          value: state.source,
          options: [
            for (final deposit in state.catalog!.deposits)
              AppSelectOption(
                value: deposit,
                label: CurrencyFormatter.toPersianDigits(deposit.number),
              ),
          ],
          onChanged: cubit.selectSource,
          trailing: AvpImage(
            image: state.source == null
                ? '${AppConstants.baseImage}issuance_select_empty.svg'
                : '${AppConstants.baseImage}loan_request_select_chevron.svg',
            width: 20,
            height: 20,
          ),
        ),
        const SizedBox(height: 20),
        const AvpImage(
          image: '${AppConstants.baseImage}card_features_separator.png',
          width: double.infinity,
          height: 1,
          fit: BoxFit.fill,
        ),
        const SizedBox(height: 20),
        Text(
          S.current.continuousRecipientIntro,
          style: AppTypography.bodyMedium.copyWith(
            fontWeight: FontWeight.w500,
            height: 20 / 14,
            letterSpacing: 0,
          ),
        ),
        const SizedBox(height: 20),
        CertificateSelect<ContinuousRecipientKind>(
          label: S.current.continuousRecipientKind,
          hint: S.current.continuousRecipientKind,
          value: state.recipientKind,
          options: [
            for (final kind in ContinuousRecipientKind.values)
              AppSelectOption(value: kind, label: continuousKindLabel(kind)),
          ],
          onChanged: cubit.selectRecipientKind,
          trailing: const AvpImage(
            image: '${AppConstants.baseImage}loan_request_select_chevron.svg',
            width: 20,
            height: 20,
          ),
        ),
        const SizedBox(height: 20),
        if (state.recipientKind == ContinuousRecipientKind.organization)
          CertificateSelect<ContinuousRecipient>(
            label: S.current.continuousOrganizationLabel,
            hint: S.current.continuousOrganizationHint,
            value: state.recipient,
            options: [
              for (final recipient in state.catalog!.organizations)
                AppSelectOption(value: recipient, label: recipient.name),
            ],
            onChanged: cubit.selectOrganization,
            trailing: AvpImage(
              image: state.recipient == null
                  ? '${AppConstants.baseImage}issuance_select_empty.svg'
                  : '${AppConstants.baseImage}loan_request_select_chevron.svg',
              width: 20,
              height: 20,
            ),
          )
        else ...[
          CertificateInput(
            label: S.current.continuousRecipientDeposit,
            hint: S.current.continuousRecipientDepositHint,
            value: state.recipientDeposit,
            latin: true,
            errorText: state.isDepositError
                ? S.current.supporterAccountInvalid
                : null,
            onChanged: cubit.updateRecipientDeposit,
            addonEnd: state.recipientDeposit.isEmpty
                ? null
                : SizedBox.square(
                    dimension: 20,
                    child: AppButton(
                      variant: AppButtonVariant.text,
                      horizontalPadding: 0,
                      onPressed: cubit.clearRecipientDeposit,
                      tooltip: S.current.continuousClearDeposit,
                      icon: const AvpImage(
                        image:
                            '${AppConstants.baseImage}loan_guarantee_clear.svg',
                        width: 20,
                        height: 20,
                      ),
                    ),
                  ),
          ),
          const SizedBox(height: 20),
          CertificateInput(
            label: S.current.continuousNationalId,
            hint: S.current.continuousNationalIdHint,
            value: state.nationalId,
            latin: true,
            numeric: true,
            maxLength: 10,
            errorText: state.isNationalIdError
                ? S.current.supporterNationalIdInvalid
                : null,
            onChanged: cubit.updateNationalId,
            addonEnd: state.nationalId.isEmpty
                ? null
                : SizedBox.square(
                    dimension: 20,
                    child: AppButton(
                      variant: AppButtonVariant.text,
                      horizontalPadding: 0,
                      onPressed: cubit.clearNationalId,
                      tooltip: S.current.debitClearNationalId,
                      icon: const AvpImage(
                        image:
                            '${AppConstants.baseImage}loan_guarantee_clear.svg',
                        width: 20,
                        height: 20,
                      ),
                    ),
                  ),
          ),
          const SizedBox(height: 20),
          if (state.inquiry == null)
            Align(
              alignment: AlignmentDirectional.centerEnd,
              child: IntrinsicWidth(
                child: Theme(
                  data: Theme.of(context).copyWith(
                    extensions: [
                      ...Theme.of(context).extensions.values
                          .where((extension) => extension is! AppColorScheme),
                      context.colors.copyWith(
                        textDisabled: AppPalette.brand300,
                        surfaceDisabled: AppPalette.brand25,
                      ),
                    ],
                  ),
                  child: AppButton(
                    label: S.current.debitInquire,
                    variant: AppButtonVariant.secondaryColor,
                    size: AppButtonSize.sm,
                    horizontalPadding: 18,
                    labelStyle: AppTypography.bodySmall.copyWith(
                      fontWeight: FontWeight.w500,
                      letterSpacing: 0,
                    ),
                    isActive: state.canInquire,
                    isLoading: state.inquiryStatus == RequestStatus.loading,
                    onPressed: cubit.inquireRecipient,
                  ),
                ),
              ),
            )
          else
            LoanValueRow(
              label: S.current.continuousRecipientName,
              value: state.recipient!.name,
              height: 44,
              bordered: false,
              backgroundColor: Colors.white,
              valueFontSize: 14,
            ),
        ],
      ],
    );
  }
}
