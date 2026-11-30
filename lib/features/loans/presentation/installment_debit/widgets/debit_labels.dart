import 'package:avp_ui/avp_ui.dart';
import 'package:pishkhan_mobile/generated/l10n.dart';

import '../../../domain/entities/installment_debit.dart';
import '../cubit/installment_debit_cubit.dart';

String debitScreenTitle(InstallmentDebitState state) => switch (state.step) {
  DebitStep.overview => S.current.debitTitle,
  DebitStep.details =>
    state.selectedLoan!.isMine
        ? S.current.debitDetailsTitle
        : S.current.debitOtherDetailsTitle,
  DebitStep.edit =>
    state.selectedLoan!.isMine
        ? S.current.debitEditTitle
        : S.current.debitEditOthersTitle,
  DebitStep.add => S.current.debitAddTitle,
};
String debitDepositLabel(DebitDepositKind kind) => switch (kind) {
  DebitDepositKind.current => S.current.debitCurrentDeposit,
  DebitDepositKind.interestFree => S.current.debitInterestFreeDeposit,
};
String debitPayerDepositLabel(DebitLoan loan, DebitPayer payer, int index) =>
    !loan.isMine
    ? debitDepositLabel(payer.deposits[index].kind)
    : payer.deposits.length == 1
    ? S.current.debitDepositNumber
    : index == 0
    ? S.current.debitFirstDeposit
    : S.current.debitSecondDeposit;
String debitReceiptBody(DebitReceipt receipt) => switch (receipt.operation) {
  DebitOperation.priority =>
    receipt.loan.isMine
        ? S.current.debitOwnReceipt
        : S.current.debitOtherReceipt(
            receipt.loan.number,
            receipt.loan.borrowerName,
          ),
  DebitOperation.addBacking => S.current.debitAddReceipt(
    receipt.loan.number,
    receipt.loan.borrowerName,
  ),
};
String debitDeleteMessage(DebitPayer payer, bool ownLoan) => ownLoan
    ? S.current.debitDeleteOtherBody(
        payer.deposits
            .map((deposit) => CurrencyFormatter.toPersianDigits(deposit.number))
            .join('، '),
        payer.name,
      )
    : S.current.debitDeleteMineBody(
        payer.deposits
            .map((deposit) => CurrencyFormatter.toPersianDigits(deposit.number))
            .join('، '),
      );
