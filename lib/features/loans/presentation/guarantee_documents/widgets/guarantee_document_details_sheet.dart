import 'package:flutter/material.dart';
import 'package:pishkhan_mobile/generated/l10n.dart';
import 'package:pishkhan_mobile/shared/widgets/app_bottom_sheet_header.dart';

import '../../../domain/entities/guarantee_document.dart';
import '../../request/widgets/loan_value_row.dart';
import 'guarantee_document_labels.dart';

class GuaranteeDocumentDetailsSheet extends StatelessWidget {
  const GuaranteeDocumentDetailsSheet({super.key, required this.document});
  final GuaranteeDocument document;
  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        AppBottomSheetHeader(
          title: S.current.guaranteeDetailsTitle,
          showRightIcon: false,
          onLeftAction: () => Navigator.of(context).pop(),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 20, 20, 32),
          child: Column(
            children: [
              LoanValueRow(
                label: S.current.guaranteeType,
                value: guaranteeTypeLabel(document.type),
                valueFontSize: 12,
              ),
              const SizedBox(height: 8),
              LoanValueRow(
                label: S.current.guaranteeIdentifier,
                value: document.identifier,
                valueDirection: TextDirection.ltr,
                valueFontSize: 12,
              ),
              const SizedBox(height: 8),
              LoanValueRow(
                label: S.current.guaranteeStatus,
                value: guaranteeStatusLabel(document.status),
                valueFontSize: 12,
              ),
              if (document.loanNumber != null) ...[
                const SizedBox(height: 8),
                LoanValueRow(
                  label: S.current.guaranteeLoanNumber,
                  value: document.loanNumber!,
                  valueDirection: TextDirection.ltr,
                  valueFontSize: 12,
                ),
              ],
            ],
          ),
        ),
      ],
    );
  }
}
