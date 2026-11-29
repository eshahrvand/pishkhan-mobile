import 'package:avp_ui/avp_ui.dart';
import 'package:flutter/material.dart';
import 'package:pishkhan_mobile/core/config/constant.dart';
import 'package:pishkhan_mobile/generated/l10n.dart';

import '../../../domain/entities/loan_application.dart';
import '../../../domain/entities/loan_credit_assessment.dart';
import 'loan_value_row.dart';
import 'loan_money.dart';
import 'loan_text_link.dart';

class LoanPaymentSummary extends StatelessWidget {
  const LoanPaymentSummary({
    super.key,
    required this.repayment,
    required this.assessment,
    required this.isActive,
    required this.onInstallmentsPressed,
  });
  final LoanRepayment repayment;
  final LoanCreditAssessment assessment;
  final bool isActive;
  final VoidCallback onInstallmentsPressed;
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (repayment == LoanRepayment.installments)
          Padding(
            padding: const EdgeInsets.only(left: 1),
            child: LoanValueRow(
              height: 44,
              valueWidth: 140,
              labelStyle: AppTypography.bodySmall.copyWith(
                fontWeight: FontWeight.w500,
                letterSpacing: 0,
                color: context.colors.textSecondary,
              ),
              label: S.current.loanRequestMonthly,
              valueContent: LoanMoney(
                amountRial: assessment.monthlyPaymentRial,
                highlightUnit: true,
              ),
              backgroundColor: context.colors.primarySubtle,
              bordered: false,
              icon: '${AppConstants.baseImage}loan_request_money.svg',
            ),
          ),
        const SizedBox(height: 20),
        LoanTextLink(
          label: S.current.loanRequestTable,
          isActive: isActive,
          onPressed: onInstallmentsPressed,
        ),
      ],
    );
  }
}
