import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../shared/dashboard_service_group.dart';
import '../../shared/dashboard_services.dart';
import '../../shared/widgets/dashboard_service_option.dart';

/// Measures the rendered labels so each category uses pairs or full-width rows.
class DashboardServiceOptionsLayout extends StatelessWidget {
  const DashboardServiceOptionsLayout({
    super.key,
    required this.choices,
    required this.onSelected,
  });

  final List<DashboardServiceChoice> choices;
  final ValueChanged<DashboardService> onSelected;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        const spacing = 8.0;
        final labelWidth = math.max(
          0.0,
          (constraints.maxWidth - spacing) / 2 -
              DashboardServiceOption.horizontalPadding * 2 -
              DashboardServiceOption.borderWidth * 2 -
              DashboardServiceOption.iconSize -
              DashboardServiceOption.iconSpacing,
        );
        final rows = <List<DashboardServiceChoice>>[];
        var canPairWithPrevious = false;
        for (final choice in choices) {
          final painter = TextPainter(
            text: TextSpan(
              text: choice.service.catalogLabel(),
              style: DefaultTextStyle.of(context).style
                  .merge(DashboardServiceOption.labelStyle),
            ),
            textDirection: Directionality.of(context),
            textScaler: MediaQuery.textScalerOf(context),
            locale: Localizations.maybeLocaleOf(context),
            maxLines: 1,
          )..layout(maxWidth: labelWidth);
          final fitsHalfWidth = !painter.didExceedMaxLines;
          painter.dispose();
          if (fitsHalfWidth && canPairWithPrevious) {
            rows.last.add(choice);
            canPairWithPrevious = false;
          } else {
            rows.add([choice]);
            canPairWithPrevious = fitsHalfWidth;
          }
        }
        return Column(
          spacing: spacing,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            for (final row in rows)
              Row(
                spacing: spacing,
                children: [
                  for (final choice in row)
                    Expanded(
                      child: DashboardServiceOption(
                        service: choice.service,
                        enabled: choice.canSelect,
                        onSelected: onSelected,
                      ),
                    ),
                ],
              ),
          ],
        );
      },
    );
  }
}
