import 'package:avp_ui/avp_ui.dart';
import 'package:flutter/material.dart';
import 'package:pishkhan_mobile/generated/l10n.dart';
import 'package:pishkhan_mobile/shared/widgets/app_decision_sheet.dart';

class LoanEstimateGuideSheet extends StatelessWidget {
  const LoanEstimateGuideSheet({super.key});

  @override
  Widget build(BuildContext context) {
    return AppDecisionSheet(
      message: S.current.loanEstimateGuideBody,
      confirmLabel: S.current.loanEstimateUnderstood,
      onConfirm: () {
        Navigator.of(context).pop();
      },
      messageContent: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            S.current.loanEstimateGuideTitle,
            style: AppTypography.titleSmall,
          ),
          const SizedBox(height: 20),
          Text.rich(
            TextSpan(
              children: [
                TextSpan(
                  text: S.current.loanEstimateNormalLabel,
                  style: AppTypography.titleSmall,
                ),
                TextSpan(text: S.current.loanEstimateNormalBody),
              ],
            ),
            style: AppTypography.bodyMedium.copyWith(letterSpacing: 0),
          ),
          Text.rich(
            TextSpan(
              children: [
                TextSpan(
                  text: S.current.loanEstimateAdvancedLabel,
                  style: AppTypography.titleSmall,
                ),
                TextSpan(text: S.current.loanEstimateAdvancedBody),
              ],
            ),
            style: AppTypography.bodyMedium.copyWith(letterSpacing: 0),
          ),
        ],
      ),
    );
  }
}
