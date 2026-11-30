import '../entities/installment_debit.dart';

List<DebitLoan> visibleDebitLoans(DebitCatalog catalog, DebitTab tab) =>
    List.unmodifiable(
      catalog.loans.where(
        (loan) => tab == DebitTab.myLoans
            ? loan.isMine
            : !loan.isMine && loan.payers.any((payer) => payer.isMine),
      ),
    );
DebitCatalog replaceDebitLoan(DebitCatalog catalog, DebitLoan loan) =>
    DebitCatalog(
      loans: [
        for (final item in catalog.loans) item.id == loan.id ? loan : item,
      ],
      bankTime: catalog.bankTime,
      consentVersion: catalog.consentVersion,
      terms: catalog.terms,
    );
List<DebitPayerView> debitPayerViews(
  DebitLoan loan, {
  List<DebitPayer>? draft,
}) {
  final pending = draft == null ? loan.pendingPriority : null;
  final removed = pending == null
      ? <DebitPayer>[]
      : loan.payers
            .where((payer) => !pending.orderedIds.contains(payer.id))
            .toList();
  final active =
      draft ??
      (pending == null
          ? loan.payers
          : [
              for (final id in pending.orderedIds)
                loan.payers.singleWhere((payer) => payer.id == id),
            ]);
  final ordered = [...active];
  if (loan.isMine) {
    ordered.addAll(removed);
  } else {
    // Keep pending removals at their previous visible slots for others' loans.
    for (var index = 0; index < loan.payers.length; index++) {
      if (removed.contains(loan.payers[index])) {
        ordered.insert(index, loan.payers[index]);
      }
    }
  }
  var priority = 0;
  return List.unmodifiable([
    for (final payer in ordered)
      DebitPayerView(
        payer: payer,
        priority: removed.contains(payer) ? null : ++priority,
        pendingRemoval: removed.contains(payer),
        canMove: loan.isMine || payer.isMine,
        canRemove: loan.isMine ? !payer.isMine : payer.isMine,
      ),
  ]);
}

bool debitPriorityChanged(DebitLoan loan, List<DebitPayerView> draft) =>
    loan.payers.length != draft.length ||
    List.generate(
      draft.length,
      (index) => index,
    ).any((i) => loan.payers[i].id != draft[i].payer.id);

/// Reorder indices come from Flutter's actual drag event. Invalid destinations
/// are rejected here; UI never interprets bank-allowed movement positions.
List<DebitPayerView> reorderDebitPayers(
  DebitLoan loan,
  List<DebitPayerView> draft,
  int oldIndex,
  int newIndex,
) {
  final moved = draft[oldIndex];
  if (!moved.canMove) return draft;
  final payers = [for (final row in draft) row.payer];
  payers.removeAt(oldIndex);
  payers.insert(newIndex, moved.payer);
  if (!loan.isMine && !isDebitOrderAllowed(loan, payers)) return draft;
  return debitPayerViews(loan, draft: payers);
}

bool isDebitOrderAllowed(DebitLoan loan, List<DebitPayer> proposed) {
  if (proposed.isEmpty ||
      proposed.map((payer) => payer.id).toSet().length != proposed.length) {
    return false;
  }
  if (proposed.any((payer) => !loan.payers.contains(payer))) return false;
  if (loan.isMine) {
    return loan.payers.where((payer) => payer.isMine).every(proposed.contains);
  }
  final fixed = loan.payers.where((payer) => !payer.isMine).toList();
  final nextFixed = proposed.where((payer) => !payer.isMine).toList();
  if (fixed.length != nextFixed.length ||
      List.generate(
        fixed.length,
        (i) => i,
      ).any((i) => fixed[i] != nextFixed[i])) {
    return false;
  }
  for (var index = 0; index < proposed.length; index++) {
    if (!proposed[index].isMine) continue;
    var left = index - 1;
    var right = index + 1;
    while (left >= 0 && proposed[left].isMine) {
      left--;
    }
    while (right < proposed.length && proposed[right].isMine) {
      right++;
    }
    if (!(left >= 0 && proposed[left].isBorrower) &&
        !(right < proposed.length && proposed[right].isBorrower)) {
      return false;
    }
  }
  return true;
}

DateTime debitBankDay(DateTime time) {
  final local = time.toUtc().add(const Duration(hours: 3, minutes: 30));
  return DateTime.utc(local.year, local.month, local.day);
}

DateTime debitNextBankDay(DateTime time) =>
    debitBankDay(time)
        .add(const Duration(days: 1))
        .subtract(const Duration(hours: 3, minutes: 30));

List<DebitLoanSummary> debitLoanSummaries(DebitCatalog catalog, DebitTab tab) =>
    [
      for (final loan in visibleDebitLoans(catalog, tab))
        DebitLoanSummary(
          loan: loan,
          backingDepositCount: loan.payers.fold(
            0,
            (sum, payer) => sum + payer.deposits.length,
          ),
          myDeposits: loan.payers
              .where((payer) => payer.isMine)
              .expand((payer) => payer.deposits)
              .toList(),
        ),
    ];
List<DebitDepositChoice> debitSecondChoices(
  List<DebitDeposit> deposits,
  DebitDeposit? first,
) => [
  const DebitDepositChoice(),
  for (final deposit in deposits)
    if (deposit != first) DebitDepositChoice(deposit),
];
