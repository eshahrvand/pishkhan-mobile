import 'package:pishkhan_mobile/core/config/constant.dart';
import 'package:avp_ui/avp_ui.dart';
import 'package:flutter/material.dart';
import 'package:pishkhan_mobile/features/dashboard/presentation/shared/dashboard_services.dart';

class DashboardCategoryHeading extends StatelessWidget {
  const DashboardCategoryHeading({
    super.key,
    required this.category,
    this.active = false,
    this.collapsed = false,
    this.onTap,
    this.search = false,
    this.expandedAsset,
    this.label,
  });
  final DashboardCategory category;
  final bool active, search, collapsed;
  final VoidCallback? onTap;
  final String? expandedAsset;
  final String? label;
  @override
  Widget build(BuildContext context) {
    final color = active && !collapsed
        ? context.colors.primary
        : search
        ? AppDashboardColors.categorySearch
        : AppDashboardColors.categoryMuted;
    final heading = Row(
      children: [
        AvpImage(
          image: collapsed
              ? category.asset
              : expandedAsset ?? category.activeAsset,
          color: color,
          width: 20,
          height: 20,
        ),
        const SizedBox(width: 6),
        Text(
          label ?? category.label(),
          style: AppTypography.bodyMedium.copyWith(
            color: color,
            fontWeight: active && !collapsed
                ? FontWeight.w600
                : FontWeight.w500,

            letterSpacing: 0,
          ),
        ),
        if (!search) ...[
          const SizedBox(width: 12),
          Expanded(
            child: SizedBox(
              height: 1,
              child: AvpImage(
                image: category.dividerAsset,
                color: collapsed ? context.colors.borderSubtle : null,
                fit: BoxFit.fill,
              ),
            ),
          ),
          if (active) ...[
            const SizedBox(width: 12),
            AvpImage(
              image: collapsed
                  ? '${AppConstants.baseImage}dashboard_sheet_category_closed_arrow.svg'
                  : '${AppConstants.baseImage}dashboard_category_collapse.svg',
              width: 24,
              height: 24,
            ),
          ],
        ],
      ],
    );
    return InkWell(
      onTap: onTap,
      overlayColor: const WidgetStatePropertyAll(Colors.transparent),
      splashFactory: NoSplash.splashFactory,
      child: Container(
        constraints: BoxConstraints(minHeight: search ? 28 : 20),
        decoration: search
            ? BoxDecoration(
                border: Border.symmetric(
                  horizontal: BorderSide(
                    color: AppDashboardColors.favoritesBorder,
                    width: .5,
                  ),
                ),
              )
            : null,
        padding: search
            ? const EdgeInsets.symmetric(horizontal: 8, vertical: 4)
            : EdgeInsets.zero,
        child: heading,
      ),
    );
  }
}
