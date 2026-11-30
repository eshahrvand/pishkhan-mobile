import 'package:avp_ui/avp_ui.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pishkhan_mobile/core/config/constant.dart';
import 'package:pishkhan_mobile/core/enums/request_status.dart';
import 'package:pishkhan_mobile/generated/l10n.dart';

import '../../shared/widgets/loan_empty_documents_illustration.dart';
import '../cubit/installment_debit_cubit.dart';
import 'debit_loan_summary_card.dart';

class DebitOverviewContent extends StatelessWidget {
  const DebitOverviewContent({
    super.key,
    required this.state,
    required this.controller,
  });
  final InstallmentDebitState state;
  final ScrollController controller;
  @override
  Widget build(BuildContext context) {
    final cubit = context.read<InstallmentDebitCubit>();
    return RefreshIndicator(
      onRefresh: cubit.fetchCatalog,
      child: ListView(
        controller: controller,
        physics: const AlwaysScrollableScrollPhysics(),
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 76),
        children: [
          if (state.catalogStatus == RequestStatus.loading)
            const Center(child: CircularProgressIndicator()),
          if (state.catalogStatus == RequestStatus.failure)
            AppButton(
              label: S.current.dashboardRetry,
              onPressed: cubit.fetchCatalog,
            ),
          if (state.catalogStatus == RequestStatus.success) ...[
            Text(
              S.current.debitOverviewIntro,
              style: AppTypography.bodyMedium.copyWith(
                fontWeight: FontWeight.w500,
                height: 20 / 14,
                letterSpacing: 0,
              ),
            ),
            const SizedBox(height: 16),
            const AvpImage(
              image: '${AppConstants.baseImage}card_features_separator.png',
              width: double.infinity,
              height: 1,
              fit: BoxFit.fill,
            ),
            const SizedBox(height: 16),
            if (state.visibleLoans.isEmpty) ...[
              const Center(child: LoanEmptyDocumentsIllustration()),
              const SizedBox(height: 12),
              Text(
                S.current.debitEmpty,
                textAlign: TextAlign.center,
                style: AppTypography.bodyMedium,
              ),
            ],
            for (var index = 0; index < state.visibleLoans.length; index++) ...[
              DebitLoanSummaryCard(
                summary: state.visibleLoans[index],
                onDetails: () =>
                    cubit.selectLoan(state.visibleLoans[index].loan),
              ),
              if (index < state.visibleLoans.length - 1)
                const SizedBox(height: 10),
            ],
          ],
        ],
      ),
    );
  }
}
