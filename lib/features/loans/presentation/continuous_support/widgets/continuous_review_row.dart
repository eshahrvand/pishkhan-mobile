import 'package:avp_ui/avp_ui.dart';
import 'package:flutter/material.dart';

class ContinuousReviewRow extends StatelessWidget {
  const ContinuousReviewRow({
    super.key,
    required this.label,
    required this.dividerAsset,
    this.value = '',
    this.valueContent,
  });
  final String label, dividerAsset, value;
  final Widget? valueContent;
  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final stackValues =
            constraints.maxWidth <
            300 * MediaQuery.textScalerOf(context).scale(12) / 12;
        return Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            if (stackValues) ...[
              Text(
                label,
                style: AppTypography.bodySmall.copyWith(
                  color: AppPalette.gray700,
                  letterSpacing: 0,
                ),
              ),
              const SizedBox(height: 4),
            ],
            Row(
              children: [
                if (!stackValues) ...[
                  Text(
                    label,
                    style: AppTypography.bodySmall.copyWith(
                      color: AppPalette.gray700,
                      letterSpacing: 0,
                    ),
                  ),
                  const SizedBox(width: 8),
                ],
                Expanded(
                  child: AvpImage(
                    image: dividerAsset,
                    height: .5,
                    fit: BoxFit.fill,
                  ),
                ),
                const SizedBox(width: 8),
                ConstrainedBox(
                  constraints: BoxConstraints(
                    maxWidth: stackValues
                        ? constraints.maxWidth - 32
                        : constraints.maxWidth / 2,
                  ),
                  child:
                      valueContent ??
                      Text(
                        value,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        textAlign: TextAlign.left,
                        style: AppTypography.bodySmall.copyWith(
                          fontWeight: FontWeight.w500,
                          letterSpacing: 0,
                        ),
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
