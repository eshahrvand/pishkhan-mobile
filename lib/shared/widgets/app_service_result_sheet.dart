import 'package:avp_ui/avp_ui.dart';
import 'package:flutter/material.dart';
import 'package:pishkhan_mobile/core/config/constant.dart';
import 'package:pishkhan_mobile/generated/l10n.dart';
import 'package:pishkhan_mobile/shared/widgets/app_bottom_sheet_header.dart';

class AppServiceResultSheet extends StatelessWidget {
  const AppServiceResultSheet({
    super.key,
    required this.title,
    this.body,
    required this.onBack,
    this.primaryLabel,
    this.onPrimary,
    this.image = '${AppConstants.baseImage}loan_request_success.svg',
    this.trackingId,
    this.backFlex = 120,
    this.primaryFlex = 203,
    this.onCopy,
    this.backLabel,
    this.titleAlign,
    this.bodyAlign = TextAlign.justify,
  });

  final String title;
  final String? body;
  final String image;
  final String? primaryLabel;
  final String? backLabel;
  final String? trackingId;
  final int backFlex;
  final int primaryFlex;
  final VoidCallback? onPrimary;
  final VoidCallback onBack;
  final VoidCallback? onCopy;
  final TextAlign? titleAlign;
  final TextAlign bodyAlign;

  @override
  Widget build(BuildContext context) {
    final hasPrimary = primaryLabel != null && onPrimary != null;
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const AppBottomSheetHeader(type: AppBottomSheetHeaderType.handleOnly),
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 20, 20, 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Center(child: AvpImage(image: image, width: 64, height: 64)),
              const SizedBox(height: 20),
              Text(
                title,
                textAlign: titleAlign,
                style: AppTypography.titleSmall,
              ),
              if (body != null) ...[
                const SizedBox(height: 20),
                Text(
                  body!,
                  textAlign: bodyAlign,
                  style: AppTypography.bodyMedium.copyWith(
                    height: 20 / 14,
                    fontWeight: FontWeight.w400,
                    letterSpacing: 0,
                  ),
                ),
              ],
              if (trackingId != null) ...[
                const SizedBox(height: 20),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  height: 44,
                  decoration: BoxDecoration(
                    color: context.colors.surface,
                    borderRadius: AppRadius.borderSm,
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: Text(
                          S.current.loanDeferralTracking,
                          style: AppTypography.bodySmall,
                        ),
                      ),
                      SizedBox.square(
                        dimension: 20,
                        child: AppButton(
                          onPressed: onCopy,
                          horizontalPadding: 0,
                          variant: AppButtonVariant.text,
                          tooltip: S.current.loanDeferralCopy,
                          icon: const AvpImage(
                            image:
                                '${AppConstants.baseImage}loan_deferral_copy.svg',
                            width: 20,
                            height: 20,
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Text(
                        trackingId!,
                        textDirection: TextDirection.ltr,
                        style: AppTypography.bodySmall,
                      ),
                    ],
                  ),
                ),
              ],
              const SizedBox(height: 32),
              if (hasPrimary)
                Row(
                  children: [
                    Expanded(
                      flex: backFlex,
                      child: AppButton(
                        label: backLabel ?? S.current.backLabel,
                        variant: AppButtonVariant.secondaryGray,
                        constrainLabel: true,
                        horizontalPadding: 8,
                        size: AppButtonSize.lg,
                        onPressed: onBack,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      flex: primaryFlex,
                      child: AppButton(
                        label: primaryLabel!,
                        size: AppButtonSize.lg,
                        horizontalPadding: 8,
                        constrainLabel: true,
                        onPressed: onPrimary,
                      ),
                    ),
                  ],
                )
              else
                AppButton(
                  label: backLabel ?? S.current.backLabel,
                  size: AppButtonSize.lg,
                  onPressed: onBack,
                ),
            ],
          ),
        ),
      ],
    );
  }
}
