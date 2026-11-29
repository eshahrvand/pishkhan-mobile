import 'package:avp_ui/avp_ui.dart';
import 'package:flutter/material.dart';
import 'package:pishkhan_mobile/core/config/constant.dart';
import 'package:pishkhan_mobile/generated/l10n.dart';

import '../../request/widgets/loan_text_link.dart';

/// Shared authored header and selection surface; each flow authors its own rows.
class LoanSelectionCard extends StatelessWidget {
  const LoanSelectionCard({
    super.key,
    required this.loanNumber,
    required this.selected,
    required this.selection,
    required this.child,
    required this.onSelected,
    required this.onDetails,
  });
  final String loanNumber;
  final bool selected;
  final Widget selection;
  final Widget child;
  final VoidCallback onSelected;
  final VoidCallback onDetails;
  @override
  Widget build(BuildContext context) {
    return Material(
      color: context.colors.surface,
      shape: RoundedRectangleBorder(
        borderRadius: AppRadius.borderSm,
        side: BorderSide(
          color: selected
              ? context.colors.primary
              : context.colors.borderSubtle,
        ),
      ),
      child: InkWell(
        onTap: onSelected,
        hoverColor: Colors.transparent,
        highlightColor: Colors.transparent,
        splashFactory: NoSplash.splashFactory,
        borderRadius: AppRadius.borderSm,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                width: 28,
                child: Align(
                  alignment: AlignmentDirectional.centerStart,
                  child: selection,
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Column(
                  children: [
                    ConstrainedBox(
                      constraints: const BoxConstraints(minHeight: 22),
                      child: Row(
                        children: [
                          const AvpImage(
                            image:
                                '${AppConstants.baseImage}loan_request_coins.svg',
                            width: 18,
                            height: 18,
                          ),
                          const SizedBox(width: 4),
                          Expanded(
                            child: Text(
                              loanNumber,
                              textDirection: TextDirection.ltr,
                              textAlign: TextAlign.right,
                              style: AppTypography.bodySmall.copyWith(
                                fontWeight: FontWeight.w600,
                                letterSpacing: 0,
                              ),
                            ),
                          ),
                          const SizedBox(width: 10),
                          LoanTextLink(
                            label: S.current.loanRequestDetails,
                            onPressed: onDetails,
                            showArrow: false,
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 8),
                    const AvpImage(
                      image:
                          '${AppConstants.baseImage}loan_deferral_divider.svg',
                      width: double.infinity,
                      height: .5,
                    ),
                    const SizedBox(height: 8),
                    child,
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
