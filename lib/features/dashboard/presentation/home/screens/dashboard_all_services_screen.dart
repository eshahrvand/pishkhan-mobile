import 'package:avp_ui/avp_ui.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pishkhan_mobile/core/config/constant.dart';
import 'package:pishkhan_mobile/core/router/card_features_navigation.dart';
import 'package:pishkhan_mobile/core/router/navigation_actions.dart';
import 'package:pishkhan_mobile/generated/l10n.dart';
import 'package:pishkhan_mobile/shared/widgets/app_top_bar.dart';

import '../../shared/dashboard_services.dart';
import '../cubit/home_cubit.dart';
import '../cubit/home_effect.dart';
import '../widgets/dashboard_catalogue_group.dart';

class DashboardAllServicesScreen extends StatelessWidget {
  const DashboardAllServicesScreen({super.key});

  void _openService(BuildContext context, HomeState state) {
    final effect = state.effect as HomeServiceRequested;
    context.read<HomeCubit>().consumeHomeInteraction();
    final opened = openCardFeaturesService(context, effect.serviceId);
    if (!opened) {
      avpSnackBar(
        context: context,
        type: AvpSnackBarType.error,
        message: S.current.cardFeatureUnavailable,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => HomeCubit(
        servicePickerLabels: {
          for (final service in DashboardService.values)
            service: service.allServicesLabel(),
        },
      )..openServicesCatalogue(),
      child: BlocListener<HomeCubit, HomeState>(
        listenWhen: (previous, current) =>
            previous.effect != current.effect &&
            current.effect is HomeServiceRequested,
        listener: _openService,
        child: Directionality(
          textDirection: TextDirection.rtl,
          child: Scaffold(
            backgroundColor: context.colors.surfaceSubtle,
            body: SafeArea(
              child: Column(
                children: [
                  AppTopBar(
                    title: S.current.dashboardAllServices,
                    showLeadingActions: false,
                    trailingIcon: const AvpImage(
                      image: '${AppConstants.baseImage}dashboard_all_back.svg',
                      width: 24,
                      height: 24,
                    ),
                    trailingTooltip: MaterialLocalizations.of(context)
                        .backButtonTooltip,
                    onTrailingPressed: () => NavigationActions.back(context),
                  ),
                  Expanded(
                    child: BlocBuilder<HomeCubit, HomeState>(
                      builder: (context, state) {
                        return SingleChildScrollView(
                          padding: const EdgeInsets.fromLTRB(16, 16, 16, 32),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              AppSearchField(
                                hintText: S.current.dashboardSearchHint,
                                textStyle: AppTypography.bodyMedium.copyWith(
                                  letterSpacing: 0,
                                ),
                                searchIcon: const SizedBox(
                                  width: 48,
                                  height: 44,
                                  child: Center(
                                    child: AvpImage(
                                      image:
                                          '${AppConstants.baseImage}dashboard_catalog_search.svg',
                                      width: 20,
                                      height: 20,
                                    ),
                                  ),
                                ),
                                clearIcon: const AvpImage(
                                  image:
                                      '${AppConstants.baseImage}dashboard_search_clear.svg',
                                ),
                                onChanged: context
                                    .read<HomeCubit>()
                                    .updateServicePickerQuery,
                              ),
                              const SizedBox(height: 24),
                              if (state.servicePickerGroups.isEmpty)
                                Text(
                                  S.current.dashboardNoServices,
                                  style: AppTypography.bodyMedium,
                                ),
                              for (final group
                                  in state.servicePickerGroups) ...[
                                if (group != state.servicePickerGroups.first)
                                  const SizedBox(height: 24),
                                DashboardCatalogueGroup(
                                  group: group,
                                  isSearching: state.isServicePickerSearching,
                                ),
                              ],
                            ],
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
