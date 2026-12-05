import 'package:avp_ui/avp_ui.dart';
import 'package:flutter/material.dart';

import '../../shared/dashboard_services.dart';

class DashboardCatalogueIcon extends StatelessWidget {
  const DashboardCatalogueIcon({super.key, required this.service});

  final DashboardService service;

  @override
  Widget build(BuildContext context) {
    return SizedBox.square(
      dimension: 32,
      child: Padding(
        // Keep the exported groups inside their original 32px Figma frames.
        padding: switch (service) {
          DashboardService.issueCheque => const EdgeInsets.fromLTRB(
            2.6752,
            6.6656,
            4.5824,
            4.064,
          ),
          DashboardService.sms => const EdgeInsets.fromLTRB(
            1.3344,
            1.3344,
            2.0096,
            2.0064,
          ),
          DashboardService.continuousSupport => const EdgeInsets.fromLTRB(
            2.9984,
            4.4064,
            3.0016,
            4.2592,
          ),
          DashboardService.introduce => const EdgeInsets.symmetric(
            horizontal: 5.9456,
            vertical: 5.3216,
          ),
          _ => EdgeInsets.zero,
        },
        child: AvpImage(image: service.allServicesAsset),
      ),
    );
  }
}
