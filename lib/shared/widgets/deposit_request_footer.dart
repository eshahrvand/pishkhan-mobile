import 'request_terms_consent.dart';

import 'package:avp_ui/avp_ui.dart';
import 'package:flutter/material.dart';
import 'package:pishkhan_mobile/generated/l10n.dart';

import 'certificate_fields.dart';

class DepositRequestFooter extends StatelessWidget {
  const DepositRequestFooter({
    super.key,
    required this.termsAccepted,
    required this.onTermsChanged,
    required this.onTermsRequested,
    required this.onSubmit,
    required this.isLoading,
    required this.isActive,
    this.errorText,
    this.submitLabel,
    this.termsLabel,
    this.termsPrompt,
    this.bottomPadding = 20,
    this.disabledAppearance = AppButtonDisabledAppearance.service,
  });
  final bool termsAccepted;
  final ValueChanged<bool>? onTermsChanged;
  final VoidCallback onTermsRequested;
  final VoidCallback onSubmit;
  final bool isLoading;
  final bool isActive;
  final String? errorText;
  final String? submitLabel;
  final String? termsLabel;
  final String? termsPrompt;
  final double bottomPadding;
  final AppButtonDisabledAppearance disabledAppearance;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.fromLTRB(16, 0, 16, bottomPadding),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          RequestTermsConsent(
            termsAccepted: termsAccepted,
            onTermsChanged: onTermsChanged,
            onTermsRequested: onTermsRequested,
            termsLabel: termsLabel,
            termsPrompt: termsPrompt,
          ),
          const SizedBox(height: 16),
          if (errorText != null) ...[
            Text(
              errorText!,
              style: certificateLabelStyle(context)
                  .copyWith(color: context.colors.error),
            ),
            const SizedBox(height: 8),
          ],
          AppButton(
            label: submitLabel ?? S.current.issuanceSubmit,
            size: AppButtonSize.lg,
            constrainLabel: true,
            disabledAppearance: disabledAppearance,
            isLoading: isLoading,
            isActive: isActive,
            onPressed: onSubmit,
          ),
        ],
      ),
    );
  }
}
