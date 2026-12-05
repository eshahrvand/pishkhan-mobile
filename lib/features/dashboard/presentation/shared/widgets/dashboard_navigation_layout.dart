import 'dart:math' as math;

import 'package:avp_ui/avp_ui.dart';
import 'package:flutter/material.dart';

import '../dashboard_tab.dart';

/// Shared physical dimensions for the overlaid navigation and its scroll inset.
abstract final class DashboardNavigationLayout {
  static const barPadding = 8.0;
  static const itemVerticalPadding = 8.0;
  static const iconWidth = 21.0;
  static const iconHeight = 20.0;
  static const bottomOffset = 16.0;
  static const contentGap = 16.0;
  static final labelStyle = AppTypography.bodySmall.copyWith(letterSpacing: 0);

  static double itemHeightOf(BuildContext context) {
    var contentHeight = iconHeight;
    for (final tab in AppPrimaryTab.values) {
      for (final weight in [FontWeight.w400, FontWeight.w600]) {
        final painter = TextPainter(
          text: TextSpan(
            text: tab.label(),
            style: labelStyle.copyWith(fontWeight: weight),
          ),
          textDirection: Directionality.of(context),
          locale: Localizations.maybeLocaleOf(context),
          textScaler: MediaQuery.textScalerOf(context),
          maxLines: 1,
        )..layout();
        contentHeight = math.max(contentHeight, painter.height);
        painter.dispose();
      }
    }
    return contentHeight + itemVerticalPadding * 2;
  }

  static double contentBottomPaddingOf(BuildContext context) {
    return MediaQuery.paddingOf(context).bottom +
        bottomOffset +
        barPadding * 2 +
        itemHeightOf(context) +
        contentGap;
  }
}
