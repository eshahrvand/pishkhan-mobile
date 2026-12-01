import 'package:avp_ui/avp_ui.dart' show JalaliDateFormatter;

import '../../domain/entities/certificate_data.dart';
import '../models/invoice_dto.dart';

InvoiceRequestDto mapInvoiceRequest(AverageBalanceRequest request) {
  final english = request.language == CertificateLanguage.english
      ? request.englishIdentity
      : null;
  return InvoiceRequestDto(
    deposits: [InvoiceDepositDto(depositNumber: request.depositNumber)],
    firstName: request.applicant!.firstName,
    lastName: request.applicant!.lastName,
    nationalCode: request.applicant!.nationalCode,
    mobile: request.applicant!.mobile,
    lang: switch (request.language) {
      CertificateLanguage.persian => 'FA',
      CertificateLanguage.english => 'EN',
    },
    turnOverType: switch (request.turnover) {
      StatementTurnover.depositsAndWithdrawals => 'BOTH',
      StatementTurnover.withdrawals => 'BED',
      StatementTurnover.deposits => 'BES',
      StatementTurnover.averageBalance => 'AVG',
    },
    dateFrom: JalaliDateFormatter.format(
      request.fromDate,
      usePersianDigits: false,
    ),
    dateTo: JalaliDateFormatter.format(request.toDate, usePersianDigits: false),
    province: request.province!,
    city: request.city!,
    postalCode: request.address.postalCode,
    address: request.address.detail,
    latinFirstName: english?.firstName,
    latinLastName: english?.lastName,
    latinFatherName: english?.fatherName,
    latinAddress: english?.address,
    passportNo: english?.passportNumber,
    passportExp: english == null
        ? null
        : '${english.passportExpiry.year.toString().padLeft(4, '0')}/${english.passportExpiry.month.toString().padLeft(2, '0')}/${english.passportExpiry.day.toString().padLeft(2, '0')}',
  );
}
