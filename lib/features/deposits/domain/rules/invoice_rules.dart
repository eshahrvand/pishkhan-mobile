abstract final class InvoiceRules {
  static bool dateRange(DateTime? from, DateTime? to) =>
      from != null && to != null && !to.isBefore(from);
}
