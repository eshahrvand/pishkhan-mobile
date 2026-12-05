import 'package:avp_ui/avp_ui.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pishkhan_mobile/shared/widgets/app_service_grid_card.dart';
import 'package:pishkhan_mobile/core/config/constant.dart';
import 'package:pishkhan_mobile/generated/l10n.dart';

import '../../shared/dashboard_service_group.dart';
import '../../shared/dashboard_services.dart';
import '../../shared/widgets/dashboard_category_heading.dart';
import '../cubit/home_cubit.dart';
import 'dashboard_catalogue_icon.dart';

class DashboardCatalogueGroup extends StatelessWidget {
  const DashboardCatalogueGroup({
    super.key,
    required this.group,
    required this.isSearching,
  });

  final DashboardServiceGroup group;
  final bool isSearching;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        DashboardCategoryHeading(
          category: group.category,
          label: group.category == DashboardCategory.requests
              ? S.current.dashboardOtherRequests
              : null,
          expandedAsset: group.category == DashboardCategory.requests
              ? '${AppConstants.baseImage}dashboard_all_category_requests.svg'
              : null,
          active: group.canToggle,
          collapsed: group.isCollapsed,
          search: isSearching,
          onTap: group.canToggle
              ? () => context.read<HomeCubit>().toggleServicePickerCategory(
                  group.category,
                )
              : null,
        ),
        if (!group.isCollapsed) ...[
          const SizedBox(height: 16),
          LayoutBuilder(
            builder: (context, constraints) {
              final columns = constraints.maxWidth >= 300 ? 4 : 3;
              final width =
                  (constraints.maxWidth - (columns - 1) * 6) / columns;
              return Wrap(
                spacing: 6,
                runSpacing: 10,
                children: [
                  for (final choice in group.choices)
                    AppServiceGridItemView(
                      width: width,
                      tileColor: AppDashboardColors.tileSurface,
                      labelStyle: AppTypography.bodySmall.copyWith(
                        color: AppPalette.blueGray600,
                        fontWeight: FontWeight.w500,
                        letterSpacing: 0,
                      ),
                      item: AppServiceGridItem(
                        id: 'all-${choice.service.id}',
                        label: choice.service.allServicesLabel(),
                        icon: DashboardCatalogueIcon(service: choice.service),
                        onTap: () => context
                            .read<HomeCubit>()
                            .applyPickerSelection(choice.service),
                      ),
                    ),
                ],
              );
            },
          ),
        ],
      ],
    );
  }
}
