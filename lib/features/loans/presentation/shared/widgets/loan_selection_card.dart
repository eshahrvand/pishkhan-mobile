import 'package:avp_ui/avp_ui.dart';
import 'package:flutter/material.dart';
import 'package:pishkhan_mobile/core/config/constant.dart';
import 'package:pishkhan_mobile/generated/l10n.dart';

import '../../request/widgets/loan_text_link.dart';

/// Shared authored header and selection surface; each flow authors its own rows.
class LoanSelectionCard extends StatelessWidget {
  const LoanSelectionCard({
    super.key,
    required this.title,
    required this.selected,
    this.selection,
    this.leadingContent,
    this.trailingContent,
    this.leadingIcon = const AvpImage(
      image: '${AppConstants.baseImage}loan_request_coins.svg',
      width: 18,
      height: 18,
    ),
    this.titleDirection = TextDirection.ltr,
    this.trailingAction,
    this.dividerAsset = '${AppConstants.baseImage}loan_deferral_divider.svg',
    this.borderRadius = AppRadius.borderSm,
    required this.child,
    this.expandedContent,
    this.showDivider = true,
    this.dividerSpacing = 8,
    this.dividerLayoutHeight = 1,
    this.dividerPaintHeight = 1,
    this.titleStyle,
    this.contentPadding = const EdgeInsets.all(16),
    this.borderColor,
    this.dividerFit = BoxFit.contain,
    this.onSelected,
    required this.onDetails,
  });
  final String title;
  final TextDirection titleDirection;
  final Widget? trailingAction;
  final String dividerAsset;
  final BorderRadius borderRadius;
  final bool selected;
  final Widget? selection;
  final Widget? leadingContent;
  final Widget? trailingContent;
  final Widget? leadingIcon;
  final Widget child;
  final Widget? expandedContent;
  final bool showDivider;
  final double dividerSpacing;
  final double dividerLayoutHeight;
  final double dividerPaintHeight;
  final TextStyle? titleStyle;
  final EdgeInsetsGeometry contentPadding;
  final Color? borderColor;
  final BoxFit dividerFit;
  final VoidCallback? onSelected;
  final VoidCallback onDetails;
  @override
  Widget build(BuildContext context) {
    return Material(
      color: context.colors.surface,
      shape: RoundedRectangleBorder(
        borderRadius: borderRadius,
        side: BorderSide(
          color:
              borderColor ??
              (selected ? context.colors.primary : context.colors.borderSubtle),
        ),
      ),
      child: InkWell(
        onTap: onSelected,
        hoverColor: Colors.transparent,
        highlightColor: Colors.transparent,
        splashFactory: NoSplash.splashFactory,
        borderRadius: borderRadius,
        child: Padding(
          padding: contentPadding,
          child: Column(
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (leadingContent != null) ...[
                    leadingContent!,
                    const SizedBox(width: 12),
                  ],
                  if (selection != null) ...[
                    SizedBox(
                      width: 28,
                      child: Align(
                        alignment: AlignmentDirectional.centerStart,
                        child: selection,
                      ),
                    ),
                    const SizedBox(width: 8),
                  ],
                  Expanded(
                    child: Column(
                      children: [
                        ConstrainedBox(
                          constraints: const BoxConstraints(minHeight: 22),
                          child: Row(
                            children: [
                              if (leadingIcon != null) ...[
                                leadingIcon!,
                                const SizedBox(width: 4),
                              ],
                              Expanded(
                                child: Text(
                                  title,
                                  textDirection: titleDirection,
                                  textAlign: TextAlign.right,
                                  style:
                                      titleStyle ??
                                      AppTypography.bodySmall.copyWith(
                                        fontWeight: FontWeight.w600,
                                        letterSpacing: 0,
                                      ),
                                ),
                              ),
                              const SizedBox(width: 10),
                              trailingAction ??
                                  LoanTextLink(
                                    label: S.current.loanRequestDetails,
                                    onPressed: onDetails,
                                    showArrow: false,
                                  ),
                            ],
                          ),
                        ),
                        if (showDivider) ...[
                          SizedBox(height: dividerSpacing),
                          // Figma's zero-height rules paint a one-pixel stroke
                          // without adding that pixel to the card's layout.
                          SizedBox(
                            height: dividerLayoutHeight,
                            child: OverflowBox(
                              minHeight: dividerPaintHeight,
                              maxHeight: dividerPaintHeight,
                              child: AvpImage(
                                image: dividerAsset,
                                fit: dividerFit,
                                width: double.infinity,
                                height: dividerPaintHeight,
                              ),
                            ),
                          ),
                          SizedBox(height: dividerSpacing),
                        ],
                        child,
                      ],
                    ),
                  ),
                  if (trailingContent != null) ...[
                    const SizedBox(width: 12),
                    trailingContent!,
                  ],
                ],
              ),
              if (expandedContent != null) ...[
                const SizedBox(height: 16),
                expandedContent!,
              ],
            ],
          ),
        ),
      ),
    );
  }
}
