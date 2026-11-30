import 'package:avp_ui/avp_ui.dart';
import 'package:pishkhan_mobile/generated/l10n.dart';

import '../../../domain/entities/support_report.dart';

String supportReportIntro(SupportReportDirection direction) =>
    switch (direction) {
      SupportReportDirection.received => S.current.supportReportsReceivedIntro,
      SupportReportDirection.sent => S.current.supportReportsSentIntro,
    };
String supportReportEmpty(SupportReportDirection direction) =>
    switch (direction) {
      SupportReportDirection.received => S.current.supportReportsReceivedEmpty,
      SupportReportDirection.sent => S.current.supportReportsSentEmpty,
    };
String supportReportOtherDepositLabel(SupportReportDirection direction) =>
    switch (direction) {
      SupportReportDirection.received =>
        S.current.supportReportsSupporterDeposit,
      SupportReportDirection.sent => S.current.supportReportsRecipientDeposit,
    };
String supportReportDate(DateTime date) {
  final bankDate = date.toUtc().add(const Duration(hours: 3, minutes: 30));
  return '\u2066${JalaliDateFormatter.format(bankDate)} - ${CurrencyFormatter.toPersianDigits('${bankDate.hour.toString().padLeft(2, '0')}:${bankDate.minute.toString().padLeft(2, '0')}')}\u2069';
}

String supportReturnMessage(SupportReport report) =>
    S.current.supportReportsReturnBody(
      CurrencyFormatter.format(report.amountRial),
      CurrencyFormatter.toPersianDigits('${report.months}'),
      CurrencyFormatter.toPersianDigits(report.myDeposit),
      report.counterpartyName,
    );
