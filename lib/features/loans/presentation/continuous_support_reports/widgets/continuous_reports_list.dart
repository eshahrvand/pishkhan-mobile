import 'package:avp_ui/avp_ui.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pishkhan_mobile/core/config/constant.dart';
import 'package:pishkhan_mobile/core/enums/request_status.dart';
import 'package:pishkhan_mobile/generated/l10n.dart';

import '../../shared/widgets/loan_empty_documents_illustration.dart';
import '../cubit/continuous_support_reports_cubit.dart';
import 'continuous_plan_card.dart';
import 'continuous_plan_banner.dart';
import 'continuous_occurrence_card.dart';

class ContinuousReportsList extends StatelessWidget {
  const ContinuousReportsList({
    super.key,
    required this.state,
    required this.controller,
  });
  final ContinuousSupportReportsState state;
  final ScrollController controller;
  @override
  Widget build(BuildContext context) {
    final cubit = context.read<ContinuousSupportReportsCubit>();
    return RefreshIndicator(
      onRefresh: cubit.fetchReports,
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
              onPressed: cubit.fetchReports,
            ),
          if (state.catalogStatus == RequestStatus.success)
            if (state.showOccurrences) ...[
              ContinuousPlanBanner(
                plan: state.selectedPlan!,
                onDetails: cubit.requestPlanDetails,
              ),
              const SizedBox(height: 16),
              const AvpImage(
                image: '${AppConstants.baseImage}card_features_separator.png',
                width: double.infinity,
                height: 1,
                fit: BoxFit.fill,
              ),
              const SizedBox(height: 16),
              for (
                var index = 0;
                index < state.visibleOccurrences.length;
                index++
              ) ...[
                ContinuousOccurrenceCard(
                  occurrence: state.visibleOccurrences[index],
                  onCancel: () => cubit.requestOccurrenceCancellation(
                    state.visibleOccurrences[index],
                  ),
                ),
                if (index < state.visibleOccurrences.length - 1)
                  const SizedBox(height: 10),
              ],
            ] else ...[
              Text(
                S.current.continuousReportsIntro,
                style: AppTypography.bodyMedium.copyWith(
                  fontWeight: FontWeight.w500,
                  height: 20 / 14,
                  color: AppPalette.gray700,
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
              if (state.visiblePlans.isEmpty)
                SizedBox(
                  height: 180,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const LoanEmptyDocumentsIllustration(
                        questionImage: AvpImage(
                          image:
                              '${AppConstants.baseImage}continuous_empty_question.svg',
                          width: 31.7851,
                          height: 25.4588,
                        ),
                        backgroundImage: AvpImage(
                          image:
                              '${AppConstants.baseImage}continuous_empty_background.svg',
                          width: 142.308,
                          height: 90.0735,
                        ),
                      ),
                      const SizedBox(height: 10),
                      Text(
                        S.current.continuousReportsEmpty,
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
                index < state.visiblePlans.length;
                index++
              ) ...[
                ContinuousPlanCard(
                  plan: state.visiblePlans[index],
                  onDetails: () => cubit.selectPlan(state.visiblePlans[index]),
                ),
                if (index < state.visiblePlans.length - 1)
                  const SizedBox(height: 10),
              ],
            ],
        ],
      ),
    );
  }
}
