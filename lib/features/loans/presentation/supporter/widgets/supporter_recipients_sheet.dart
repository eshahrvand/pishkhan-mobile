import 'package:flutter/material.dart';
import 'package:pishkhan_mobile/generated/l10n.dart';
import 'package:pishkhan_mobile/shared/widgets/app_bottom_sheet_header.dart';

import '../../../domain/entities/supporter.dart';
import 'supporter_recipient_card.dart';

class SupporterRecipientsSheet extends StatelessWidget {
  const SupporterRecipientsSheet({super.key, required this.recipients});
  final List<SupporterRecipient> recipients;
  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        AppBottomSheetHeader(
          title: S.current.supporterDetails,
          showLeftAction: false,
          showRightIcon: false,
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 20, 20, 24),
          child: Column(
            children: [
              for (var index = 0; index < recipients.length; index++) ...[
                SupporterRecipientCard(recipient: recipients[index]),
                if (index < recipients.length - 1) const SizedBox(height: 12),
              ],
            ],
          ),
        ),
      ],
    );
  }
}
