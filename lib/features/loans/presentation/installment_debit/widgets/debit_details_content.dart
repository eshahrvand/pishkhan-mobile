import 'package:avp_ui/avp_ui.dart';
import 'package:flutter/material.dart';
import 'package:pishkhan_mobile/core/config/constant.dart';
import 'package:pishkhan_mobile/generated/l10n.dart';

import '../cubit/installment_debit_cubit.dart';
import 'debit_loan_banner.dart';
import 'debit_payer_card.dart';

class DebitDetailsContent extends StatelessWidget {
  const DebitDetailsContent({
    super.key,
    required this.state,
    required this.controller,
  });
  final InstallmentDebitState state;
  final ScrollController controller;
  @override
  Widget build(BuildContext context) {
    return ListView(
      controller: controller,
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 76),
      children: [
        DebitLoanBanner(loan: state.selectedLoan!),
        const SizedBox(height: 16),
        if (!state.selectedLoan!.canEditPriority) ...[
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: AppPalette.warning50,
              borderRadius: AppRadius.borderSm,
            ),
            child: Text(
              state.selectedLoan!.pendingPriority == null
                  ? S.current.debitDailyLimit
                  : S.current.debitPendingNotice,
              style: AppTypography.bodySmall.copyWith(letterSpacing: 0),
            ),
          ),
          const SizedBox(height: 16),
        ],
        const AvpImage(
          image: '${AppConstants.baseImage}card_features_separator.png',
          width: double.infinity,
          height: 1,
          fit: BoxFit.fill,
        ),
        const SizedBox(height: 16),
        for (var index = 0; index < state.payerViews.length; index++) ...[
          DebitPayerCard(
            view: state.payerViews[index],
            loan: state.selectedLoan!,
          ),
          if (index < state.payerViews.length - 1) const SizedBox(height: 12),
        ],
      ],
    );
  }
}
