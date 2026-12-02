import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:pishkhan_mobile/generated/l10n.dart';
import 'package:pishkhan_mobile/shared/widgets/app_service_result_sheet.dart';
import 'package:pishkhan_mobile/shared/widgets/app_service_sheet.dart';

import '../../domain/entities/certificate_data.dart';

Future<void> showCertificateReceiptDialog(
  BuildContext context,
  CertificateReceipt receipt, {
  bool hideIssuanceBody = false,
}) {
  return showAppServiceSheet<void>(
    context,
    CertificateReceiptDialog(
      receipt: receipt,
      hideIssuanceBody: hideIssuanceBody,
    ),
  );
}

class CertificateReceiptDialog extends StatelessWidget {
  const CertificateReceiptDialog({
    super.key,
    required this.receipt,
    this.hideIssuanceBody = false,
  });
  final CertificateReceipt receipt;
  final bool hideIssuanceBody;

  @override
  Widget build(BuildContext context) {
    return AppServiceResultSheet(
      title: S.current.loanDeferralSuccess,
      titleAlign: TextAlign.center,
      body: receipt.isMock
          ? S.current.certificateMockComplete
          : (hideIssuanceBody ? null : S.current.issuanceComplete),
      bodyAlign: TextAlign.start,
      trackingId: receipt.reference,
      onCopy: () => Clipboard.setData(ClipboardData(text: receipt.reference)),
      onBack: () => Navigator.of(context, rootNavigator: true).pop(),
    );
  }
}
