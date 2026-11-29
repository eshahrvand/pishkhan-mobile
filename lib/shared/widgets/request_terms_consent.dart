import 'package:avp_ui/avp_ui.dart';
import 'package:flutter/material.dart';
import 'package:pishkhan_mobile/generated/l10n.dart';

import 'certificate_fields.dart';

class RequestTermsConsent extends StatelessWidget {
  const RequestTermsConsent({
    super.key,
    required this.termsAccepted,
    required this.onTermsChanged,
    required this.onTermsRequested,
    this.termsLabel,
    this.termsPrompt,
    this.backgroundColor,
  });
  final bool termsAccepted;
  final ValueChanged<bool>? onTermsChanged;
  final VoidCallback onTermsRequested;
  final String? termsLabel;
  final String? termsPrompt;
  final Color? backgroundColor;
  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: const BoxConstraints(minHeight: 44),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
      decoration: BoxDecoration(
        color: backgroundColor ?? context.colors.surface,
        borderRadius: AppRadius.borderSm,
      ),
      child: Row(
        children: [
          AppCheckbox(
            value: termsAccepted,
            size: AppCheckboxSize.md,
            onChanged: onTermsChanged,
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Wrap(
              children: [
                InkWell(
                  onTap: onTermsRequested,
                  child: Text(
                    termsLabel ?? S.current.issuanceTerms,
                    style: certificateLabelStyle(context).copyWith(
                      color: context.colors.primaryHover,
                      decoration: TextDecoration.underline,
                    ),
                  ),
                ),
                Text(
                  ' ${termsPrompt ?? S.current.issuanceTermsPrompt}',
                  style: certificateLabelStyle(context).copyWith(
                    color: context.colors.textPrimary,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
