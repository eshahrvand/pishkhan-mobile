import 'package:avp_ui/avp_ui.dart';
import 'package:flutter/material.dart';

import '../dashboard_services.dart';

class DashboardServiceOption extends StatelessWidget {
  const DashboardServiceOption({
    super.key,
    required this.service,
    required this.enabled,
    required this.onSelected,
    this.plain = false,
  });
  final DashboardService service;
  final bool enabled;
  final ValueChanged<DashboardService> onSelected;
  final bool plain;

  static const horizontalPadding = 12.0;
  static const iconSize = 16.0;
  static const iconSpacing = 4.0;
  static const borderWidth = .8;
  static final labelStyle = AppTypography.bodySmall.copyWith(
    fontWeight: FontWeight.w500,
    letterSpacing: 0,
  );
  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      enabled: enabled,
      label: service.catalogLabel(),
      child: Opacity(
        opacity: enabled ? 1 : .45,
        child: Material(
          color: plain ? Colors.transparent : AppDashboardColors.tileSurface,
          borderRadius: AppRadius.borderMd,
          child: InkWell(
            onTap: enabled ? () => onSelected(service) : null,
            borderRadius: AppRadius.borderMd,
            child: Container(
              constraints: BoxConstraints(minHeight: plain ? 20 : 40),
              padding: plain
                  ? EdgeInsets.zero
                  : const EdgeInsets.symmetric(
                      horizontal: horizontalPadding,
                      vertical: 10,
                    ),
              decoration: plain
                  ? null
                  : BoxDecoration(
                      border: Border.all(
                        color: context.colors.border,
                        width: borderWidth,
                      ),
                      borderRadius: AppRadius.borderMd,
                    ),
              child: Row(
                children: [
                  SizedBox.square(
                    dimension: iconSize,
                    child: Padding(
                      // These two exported groups have insets in their 16px
                      // Figma frames; preserve them rather than enlarging paths.
                      padding: switch (service) {
                        DashboardService.issueCheque =>
                          const EdgeInsets.fromLTRB(
                            1.3376,
                            3.3328,
                            2.2912,
                            2.032,
                          ),
                        DashboardService.sms => const EdgeInsets.fromLTRB(
                          .6672,
                          .6672,
                          1.0048,
                          1.0032,
                        ),
                        _ => EdgeInsets.zero,
                      },
                      child: AvpImage(image: service.optionAsset),
                    ),
                  ),
                  const SizedBox(width: iconSpacing),
                  Expanded(
                    child: Text(
                      service.catalogLabel(),
                      style: labelStyle.copyWith(
                        color: plain
                            ? context.colors.textPrimary
                            : AppDashboardColors.optionText,
                      ),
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
