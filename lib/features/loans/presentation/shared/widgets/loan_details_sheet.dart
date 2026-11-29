import 'package:pishkhan_mobile/features/loans/domain/entities/loan_details.dart';
import 'package:avp_ui/avp_ui.dart';
import 'package:flutter/material.dart';
import 'package:pishkhan_mobile/generated/l10n.dart';
import 'package:pishkhan_mobile/shared/widgets/app_bottom_sheet_header.dart';

import '../../request/widgets/loan_money.dart';
import '../../request/widgets/loan_value_row.dart';

class LoanDetailsSheet extends StatelessWidget {
  const LoanDetailsSheet({super.key, required this.loan, this.remainingColor});
  final LoanDetails loan;
  final Color? remainingColor;
  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        AppBottomSheetHeader(
          title: S.current.loanDeferralDetails,
          showRightIcon: false,
          onLeftAction: () => Navigator.of(context).pop(),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 20, 20, 32),
          child: Column(
            children: [
              LoanValueRow(
                label: S.current.loanDeferralTotal,
                valueContent: LoanMoney(
                  amountRial: loan.totalRial,
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                ),
                height: 48,
                padding: const EdgeInsets.symmetric(horizontal: 4),
                bordered: false,
                backgroundColor: context.colors.surfaceSubtle,
              ),
              Divider(
                height: 0,
                thickness: .5,
                color: context.colors.borderSubtle,
              ),
              LoanValueRow(
                label: S.current.loanDeferralInstallment,
                valueContent: LoanMoney(
                  amountRial: loan.installmentRial,
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                ),
                height: 48,
                padding: const EdgeInsets.symmetric(horizontal: 4),
                bordered: false,
                backgroundColor: context.colors.surfaceSubtle,
              ),
              Divider(
                height: 0,
                thickness: .5,
                color: context.colors.borderSubtle,
              ),
              LoanValueRow(
                label: S.current.loanDeferralRemaining,
                valueContent: LoanMoney(
                  amountRial: loan.remainingRial,
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                  color: remainingColor,
                ),
                height: 48,
                padding: const EdgeInsets.symmetric(horizontal: 4),
                bordered: false,
                backgroundColor: context.colors.surfaceSubtle,
              ),
              Divider(
                height: 0,
                thickness: .5,
                color: context.colors.borderSubtle,
              ),
              LoanValueRow(
                label: S.current.loanDeferralDuration,
                value: S.current.loanDeferralMonths('${loan.months}'),
                valueFontSize: 12,
                height: 48,
                padding: const EdgeInsets.symmetric(horizontal: 4),
                bordered: false,
                backgroundColor: context.colors.surfaceSubtle,
              ),
              Divider(
                height: 0,
                thickness: .5,
                color: context.colors.borderSubtle,
              ),
              LoanValueRow(
                label: S.current.loanDeferralReceived,
                value: JalaliDateFormatter.format(loan.receivedAt),
                valueFontSize: 12,
                height: 48,
                padding: const EdgeInsets.symmetric(horizontal: 4),
                bordered: false,
                backgroundColor: context.colors.surfaceSubtle,
              ),
              Divider(
                height: 0,
                thickness: .5,
                color: context.colors.borderSubtle,
              ),
              LoanValueRow(
                label: S.current.loanDeferralLast,
                value: JalaliDateFormatter.format(loan.lastInstallmentAt),
                valueFontSize: 12,
                height: 48,
                padding: const EdgeInsets.symmetric(horizontal: 4),
                bordered: false,
                backgroundColor: context.colors.surfaceSubtle,
              ),
              Divider(
                height: 0,
                thickness: .5,
                color: context.colors.borderSubtle,
              ),
              LoanValueRow(
                label: S.current.loanDeferralType,
                value: S.current.loanDeferralProduct,
                valueWidth: 240,
                valueFontSize: 12,
                height: 48,
                padding: const EdgeInsets.symmetric(horizontal: 4),
                bordered: false,
                backgroundColor: context.colors.surfaceSubtle,
              ),
              Divider(
                height: 0,
                thickness: .5,
                color: context.colors.borderSubtle,
              ),
              LoanValueRow(
                label: S.current.loanDeferralNumber,
                value: loan.number,
                valueDirection: TextDirection.ltr,
                valueFontSize: 12,
                height: 48,
                padding: const EdgeInsets.symmetric(horizontal: 4),
                bordered: false,
                backgroundColor: context.colors.surfaceSubtle,
              ),
              Divider(
                height: 0,
                thickness: .5,
                color: context.colors.borderSubtle,
              ),
              LoanValueRow(
                label: S.current.loanDeferralDeposit,
                value: loan.depositNumber,
                valueDirection: TextDirection.ltr,
                valueFontSize: 12,
                height: 48,
                padding: const EdgeInsets.symmetric(horizontal: 4),
                bordered: false,
                backgroundColor: context.colors.surfaceSubtle,
              ),
              Divider(
                height: 0,
                thickness: .5,
                color: context.colors.borderSubtle,
              ),
              LoanValueRow(
                label: S.current.loanDeferralNotYetDue,
                valueContent: LoanMoney(
                  amountRial: loan.notYetDueRial,
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                ),
                height: 48,
                padding: const EdgeInsets.symmetric(horizontal: 4),
                bordered: false,
                backgroundColor: context.colors.surfaceSubtle,
              ),
              Divider(
                height: 0,
                thickness: .5,
                color: context.colors.borderSubtle,
              ),
              LoanValueRow(
                label: S.current.loanDeferralOverdue,
                valueContent: LoanMoney(
                  amountRial: loan.overdueRial,
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                ),
                height: 48,
                padding: const EdgeInsets.symmetric(horizontal: 4),
                bordered: false,
                backgroundColor: context.colors.surfaceSubtle,
              ),
            ],
          ),
        ),
      ],
    );
  }
}
