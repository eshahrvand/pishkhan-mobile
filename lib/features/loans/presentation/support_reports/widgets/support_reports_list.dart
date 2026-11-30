import 'package:avp_ui/avp_ui.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pishkhan_mobile/core/config/constant.dart';
import 'package:pishkhan_mobile/core/enums/request_status.dart';
import 'package:pishkhan_mobile/generated/l10n.dart';

import '../../shared/widgets/loan_empty_documents_illustration.dart';
import '../cubit/support_reports_cubit.dart';
import 'support_report_card.dart';
import 'support_report_labels.dart';

class SupportReportsList extends StatelessWidget {
  const SupportReportsList({
    super.key,
    required this.state,
    required this.scrollController,
  });
  final SupportReportsState state;
  final ScrollController scrollController;
  @override
  Widget build(BuildContext context) {
    final cubit = context.read<SupportReportsCubit>();
    return RefreshIndicator(
      onRefresh: cubit.fetchReports,
      child: ListView(
        controller: scrollController,
        physics: const AlwaysScrollableScrollPhysics(),
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 76),
        children: [
          if (state.catalogStatus == RequestStatus.loading)
            const Center(child: CircularProgressIndicator()),
          if (state.catalogStatus == RequestStatus.failure)
            AppButton(
              label: S.current.dashboardRetry,
              onPressed: cubit.fetchReports,
            ),
          if (state.catalogStatus == RequestStatus.success) ...[
            Text(
              supportReportIntro(state.tab),
              style: AppTypography.bodyMedium.copyWith(
                color: AppPalette.gray700,
                fontWeight: FontWeight.w500,
                height: 20 / 14,
                letterSpacing: 0,
              ),
            ),
            const SizedBox(height: 16),
            const SizedBox(
              height: 0,
              child: OverflowBox(
                minHeight: 1,
                maxHeight: 1,
                child: AvpImage(
                  image: '${AppConstants.baseImage}card_features_separator.png',
                  width: double.infinity,
                  height: 1,
                ),
              ),
            ),
            const SizedBox(height: 16),
            if (state.visibleReports.isEmpty)
              Container(
                constraints: const BoxConstraints(minHeight: 180),
                padding: const EdgeInsets.symmetric(vertical: 7),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const LoanEmptyDocumentsIllustration(),
                    const SizedBox(height: 10),
                    Text(
                      supportReportEmpty(state.tab),
                      textAlign: TextAlign.center,
                      style: AppTypography.bodySmall.copyWith(
                        fontWeight: FontWeight.w500,
                        letterSpacing: 0,
                      ),
                    ),
                  ],
                ),
              ),
            for (
              var index = 0;
              index < state.visibleReports.length;
              index++
            ) ...[
              SupportReportCard(
                report: state.visibleReports[index],
                onReturn: () =>
                    cubit.requestReturn(state.visibleReports[index]),
              ),
              if (index < state.visibleReports.length - 1)
                const SizedBox(height: 10),
            ],
          ],
        ],
      ),
    );
  }
}
