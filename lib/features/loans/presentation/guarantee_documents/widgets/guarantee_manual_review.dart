import 'package:avp_ui/avp_ui.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pishkhan_mobile/core/config/constant.dart';
import 'package:pishkhan_mobile/generated/l10n.dart';
import 'package:pishkhan_mobile/shared/widgets/request_terms_consent.dart';

import '../cubit/guarantee_documents_cubit.dart';
import 'guarantee_document_card.dart';

class GuaranteeManualReview extends StatelessWidget {
  const GuaranteeManualReview({super.key, required this.state});
  final GuaranteeDocumentsState state;
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        GuaranteeDocumentCard(
          document: state.inquiry!.document,
          onDetails: context.read<GuaranteeDocumentsCubit>().editManualDocument,
          onEdit: context.read<GuaranteeDocumentsCubit>().editManualDocument,
        ),
        const SizedBox(height: 8),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
          decoration: BoxDecoration(
            color: state.isManualReturnable
                ? AppPalette.success50
                : AppPalette.warning50,
            borderRadius: AppRadius.borderSm,
          ),
          child: Row(
            children: [
              if (state.isManualReturnable) ...[
                const AvpImage(
                  image:
                      '${AppConstants.baseImage}loan_guarantee_status_success.svg',
                  width: 18,
                  height: 18,
                ),
                const SizedBox(width: 8),
              ],
              Expanded(
                child: Text(
                  state.isManualReturnable
                      ? S.current.guaranteeEligible
                      : S.current.guaranteeNotEligible,
                  style: AppTypography.bodySmall.copyWith(
                    letterSpacing: 0,
                    color: state.isManualReturnable
                        ? AppPalette.success600
                        : AppPalette.warning700,
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 20),
        RequestTermsConsent(
          termsAccepted: state.manualTermsAccepted,
          onTermsChanged: context
              .read<GuaranteeDocumentsCubit>()
              .updateManualTermsAcceptance,
          onTermsRequested: context
              .read<GuaranteeDocumentsCubit>()
              .requestTerms,
          termsLabel: S.current.loanDeferralTerms,
          termsPrompt: S.current.loanDeferralTermsPrompt,
          backgroundColor: context.colors.surfaceSubtle,
        ),
      ],
    );
  }
}
