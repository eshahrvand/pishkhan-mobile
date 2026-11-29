import 'package:flutter/material.dart';
import 'package:pishkhan_mobile/generated/l10n.dart';

import '../../../domain/entities/loan_deferral.dart';
import '../../shared/widgets/loan_service_result_sheet.dart';
import '../cubit/loan_deferral_cubit.dart';

class LoanDeferralReceiptSheet extends StatelessWidget {
  const LoanDeferralReceiptSheet({
    super.key,
    required this.receipt,
    required this.onCopy,
  });
  final LoanDeferralReceipt receipt;
  final VoidCallback onCopy;
  @override
  Widget build(BuildContext context) {
    return LoanServiceResultSheet(
      title: S.current.loanDeferralSuccess,
      body: S.current.loanDeferralReceipt(receipt.loanNumber),
      trackingId: receipt.trackingId,
      primaryLabel: S.current.loanDeferralReports,
      onCopy: onCopy,
      onPrimary: () =>
          Navigator.of(context).pop(LoanDeferralReceiptAction.reports),
      onBack: () => Navigator.of(context).pop(LoanDeferralReceiptAction.back),
    );
  }
}
