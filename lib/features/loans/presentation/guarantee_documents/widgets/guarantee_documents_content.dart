import 'package:avp_ui/avp_ui.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pishkhan_mobile/core/config/constant.dart';
import 'package:pishkhan_mobile/core/enums/request_status.dart';
import 'package:pishkhan_mobile/generated/l10n.dart';

import '../../../domain/entities/guarantee_document.dart';
import '../../shared/widgets/loan_empty_documents_illustration.dart';
import '../../request/widgets/loan_text_link.dart';
import '../cubit/guarantee_documents_cubit.dart';
import 'guarantee_document_card.dart';

class GuaranteeDocumentsContent extends StatelessWidget {
  const GuaranteeDocumentsContent({
    super.key,
    required this.state,
    required this.scrollController,
  });
  final GuaranteeDocumentsState state;
  final ScrollController scrollController;
  @override
  Widget build(BuildContext context) {
    return ListView(
      controller: scrollController,
      padding: const EdgeInsets.fromLTRB(16, 20, 16, 76),
      children: [
        if (state.catalogStatus == RequestStatus.loading)
          const Center(child: CircularProgressIndicator()),
        if (state.catalogStatus == RequestStatus.failure)
          AppButton(
            label: S.current.loanDeferralRetry,
            onPressed: context.read<GuaranteeDocumentsCubit>().fetchDocuments,
          ),
        if (state.catalogStatus == RequestStatus.success) ...[
          if (state.tab == GuaranteeDocumentTab.ready) ...[
            Text(
              state.catalog!.ready.isEmpty
                  ? S.current.guaranteeEmptyIntro
                  : S.current.guaranteeReadyIntro,
              style: AppTypography.bodyMedium.copyWith(
                height: 20 / 14,
                fontWeight: FontWeight.w500,
                letterSpacing: 0,
              ),
            ),
            const SizedBox(height: 20),
            const AvpImage(
              image:
                  '${AppConstants.baseImage}loan_correction_section_divider.svg',
              width: double.infinity,
              height: 1,
            ),
            const SizedBox(height: 20),
            Text(
              S.current.guaranteeReadyList,
              style: AppTypography.bodyMedium.copyWith(
                fontWeight: FontWeight.w500,
                letterSpacing: 0,
              ),
            ),
            const SizedBox(height: 20),
            if (state.visibleDocuments.isEmpty)
              Container(
                constraints: const BoxConstraints(minHeight: 180),
                padding: const EdgeInsets.symmetric(vertical: 10),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Center(child: LoanEmptyDocumentsIllustration()),
                    const SizedBox(height: 10),
                    Text(
                      S.current.guaranteeEmpty,
                      textAlign: TextAlign.center,
                      style: AppTypography.bodySmall,
                    ),
                  ],
                ),
              ),
          ],
          if (state.tab == GuaranteeDocumentTab.active) ...[
            Text(
              S.current.guaranteeActiveIntro,
              style: AppTypography.bodyMedium.copyWith(
                height: 20 / 14,
                fontWeight: FontWeight.w500,
                letterSpacing: 0,
              ),
            ),
            const SizedBox(height: 20),
          ],
          if (state.tab != GuaranteeDocumentTab.ready &&
              state.visibleDocuments.isEmpty)
            Text(S.current.cardServiceEmpty, style: AppTypography.bodyMedium),
          for (final document in state.visibleDocuments) ...[
            GuaranteeDocumentCard(
              document: document,
              selectable: state.tab == GuaranteeDocumentTab.ready,
              selected: state.selectedDocuments.contains(document),
              showStatus: state.tab != GuaranteeDocumentTab.ready,
              onSelected: () => context
                  .read<GuaranteeDocumentsCubit>()
                  .toggleDocument(document),
              onDetails: () => context
                  .read<GuaranteeDocumentsCubit>()
                  .requestDetails(document),
            ),
            const SizedBox(height: 12),
          ],
          if (state.tab == GuaranteeDocumentTab.ready) ...[
            SizedBox(height: state.visibleDocuments.isEmpty ? 20 : 8),
            const AvpImage(
              image:
                  '${AppConstants.baseImage}loan_correction_section_divider.svg',
              width: double.infinity,
              height: 1,
            ),
            const SizedBox(height: 20),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
              decoration: BoxDecoration(
                color: AppPalette.brand25,
                borderRadius: AppRadius.borderSm,
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      S.current.guaranteeMissing,
                      style: AppTypography.bodySmall.copyWith(letterSpacing: 0),
                    ),
                  ),
                  const SizedBox(width: 8),
                  LoanTextLink(
                    label: S.current.guaranteeManualAction,
                    onPressed: context
                        .read<GuaranteeDocumentsCubit>()
                        .requestManualEntry,
                    showArrow: false,
                  ),
                ],
              ),
            ),
          ],
        ],
      ],
    );
  }
}
