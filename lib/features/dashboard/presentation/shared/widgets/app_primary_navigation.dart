import 'package:pishkhan_mobile/core/config/constant.dart';
import 'package:avp_ui/avp_ui.dart';
import 'package:flutter/material.dart';

import 'dashboard_navigation_layout.dart';

import '../dashboard_tab.dart';
export '../dashboard_tab.dart';

/// Shared dashboard/cards navigation with the Figma physical RTL order.
class AppPrimaryNavigation extends StatelessWidget {
  const AppPrimaryNavigation({
    super.key,
    required this.selectedTab,
    required this.onSelected,
  });
  final AppPrimaryTab selectedTab;
  final ValueChanged<AppPrimaryTab> onSelected;
  @override
  Widget build(BuildContext context) {
    final itemHeight = DashboardNavigationLayout.itemHeightOf(context);
    return Container(
      padding: const EdgeInsets.all(DashboardNavigationLayout.barPadding),
      decoration: BoxDecoration(
        color: context.colors.surface,
        borderRadius: AppRadius.borderMd,
        boxShadow: AppShadows.sm,
      ),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final width = (constraints.maxWidth - 24 - 16) / 4;
          return Row(
            textDirection: TextDirection.rtl,
            children: [
              for (final tab in AppPrimaryTab.values) ...[
                if (tab != AppPrimaryTab.dashboard) const SizedBox(width: 8),
                SizedBox(
                  width: width + (tab == selectedTab ? 16 : 0),
                  height: itemHeight,
                  child: Semantics(
                    selected: tab == selectedTab,
                    child: Material(
                      color: tab == selectedTab
                          ? AppDashboardColors.navActive
                          : Colors.transparent,
                      borderRadius: AppRadius.borderSm,
                      child: InkWell(
                        onTap: () => onSelected(tab),
                        borderRadius: AppRadius.borderSm,
                        child: Padding(
                          padding: const EdgeInsets.symmetric(
                            vertical:
                                DashboardNavigationLayout.itemVerticalPadding,
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              SizedBox(
                                width: DashboardNavigationLayout.iconWidth,
                                height: DashboardNavigationLayout.iconHeight,
                                // Keep both SVG renderers mounted so changing tabs
                                // does not replace an icon with a loading placeholder.
                                child: IndexedStack(
                                  index: tab == selectedTab ? 1 : 0,
                                  alignment: Alignment.center,
                                  children: [
                                    AvpImage(
                                      width: tab == AppPrimaryTab.dashboard
                                          ? 20
                                          : 21,
                                      height: 20,
                                      color: context.colors.textDisabled,
                                      image: switch (tab) {
                                        AppPrimaryTab.dashboard =>
                                          '${AppConstants.baseImage}cards_nav_home.svg',
                                        AppPrimaryTab.cards =>
                                          '${AppConstants.baseImage}dashboard_nav_card.svg',
                                        AppPrimaryTab.deposits =>
                                          '${AppConstants.baseImage}dashboard_nav_deposit.svg',
                                        AppPrimaryTab.loans =>
                                          '${AppConstants.baseImage}dashboard_nav_loan.svg',
                                      },
                                    ),
                                    AvpImage(
                                      width: tab == AppPrimaryTab.dashboard
                                          ? 20
                                          : 21,
                                      height: 20,
                                      color: context.colors.textOnPrimary,
                                      image: switch (tab) {
                                        AppPrimaryTab.dashboard =>
                                          '${AppConstants.baseImage}dashboard_nav_home.svg',
                                        AppPrimaryTab.cards =>
                                          '${AppConstants.baseImage}cards_nav_active.svg',
                                        AppPrimaryTab.deposits =>
                                          '${AppConstants.baseImage}dashboard_nav_deposit_active.svg',
                                        AppPrimaryTab.loans =>
                                          '${AppConstants.baseImage}dashboard_nav_loan_active.svg',
                                      },
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(width: 2),
                              Flexible(
                                child: Text(
                                  tab.label(),
                                  maxLines: 1,
                                  style: DashboardNavigationLayout.labelStyle
                                      .copyWith(
                                        color: tab == selectedTab
                                            ? context.colors.textOnPrimary
                                            : context.colors.textDisabled,
                                        fontWeight: tab == selectedTab
                                            ? FontWeight.w600
                                            : FontWeight.w400,

                                        letterSpacing: 0,
                                      ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ],
          );
        },
      ),
    );
  }
}
