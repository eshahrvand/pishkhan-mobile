import 'package:avp_ui/avp_ui.dart';
import 'package:flutter/material.dart';

/// Existing loan-service tab surface, shared without owning tab selection.
class LoanServiceTabButton extends StatelessWidget {
  const LoanServiceTabButton({
    super.key,
    required this.label,
    required this.selected,
    required this.enabled,
    required this.onPressed,
    this.labelStyle,
    this.inactiveBorderWidth = .5,
  });
  final String label;
  final bool selected;
  final bool enabled;
  final VoidCallback onPressed;
  final TextStyle? labelStyle;
  final double inactiveBorderWidth;
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 40,
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(
            color: selected
                ? context.colors.primary
                : context.colors.borderSubtle,
            width: selected ? 2 : inactiveBorderWidth,
          ),
        ),
      ),
      child: AppButton(
        label: label,
        variant: AppButtonVariant.text,
        horizontalPadding: 0,
        isActive: enabled,
        foregroundColor: selected
            ? context.colors.primary
            : context.colors.textSecondary,
        labelStyle: labelStyle ?? AppTypography.bodySmall,
        constrainLabel: true,
        onPressed: onPressed,
      ),
    );
  }
}
