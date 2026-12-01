import 'package:avp_ui/avp_ui.dart';
import 'package:flutter/material.dart';
import 'package:pishkhan_mobile/core/config/constant.dart';
import 'package:pishkhan_mobile/generated/l10n.dart';
import 'package:pishkhan_mobile/shared/widgets/app_request_report_card_detail_row.dart';

import '../../../domain/entities/continuous_support.dart';
import '../../request/widgets/loan_text_link.dart';

class ContinuousPlanBanner extends StatelessWidget {
  const ContinuousPlanBanner({
    super.key,
    required this.plan,
    required this.onDetails,
  });
  final ContinuousPlan plan;
  final VoidCallback onDetails;
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: AppPalette.brand25,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  alignment: AlignmentDirectional.centerStart,
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        CurrencyFormatter.toPersianDigits(
                          plan.request.source.number,
                        ),
                        style: AppTypography.bodyMedium.copyWith(
                          fontWeight: FontWeight.w500,
                          letterSpacing: 0,
                        ),
                      ),
                      const SizedBox(width: 8),
                      const AvpImage(
                        image:
                            '${AppConstants.baseImage}continuous_report_arrow.svg',
                        width: 20,
                        height: 20,
                      ),
                      const SizedBox(width: 8),
                      Text(
                        CurrencyFormatter.toPersianDigits(
                          plan.request.recipient.number,
                        ),
                        style: AppTypography.bodyMedium.copyWith(
                          fontWeight: FontWeight.w500,
                          letterSpacing: 0,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(width: 8),
              LoanTextLink(
                label: S.current.reportDetails,
                onPressed: onDetails,
                showArrow: false,
              ),
            ],
          ),
          const SizedBox(height: 8),
          const AvpImage(
            image: '${AppConstants.baseImage}support_report_divider.svg',
            width: double.infinity,
            height: .5,
            fit: BoxFit.fill,
          ),
          const SizedBox(height: 8),
          AppRequestReportCardDetailRow(
            label: S.current.continuousRecipientLabel,
            value: plan.request.recipient.name,
          ),
        ],
      ),
    );
  }
}
