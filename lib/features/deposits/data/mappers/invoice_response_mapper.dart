import 'package:pishkhan_mobile/core/result/failure.dart';
import 'package:pishkhan_mobile/core/result/result.dart';

import '../../domain/entities/certificate_data.dart';
import '../models/invoice_dto.dart';

Result<CertificateReceipt> mapInvoiceReceipt(InvoiceResponseDto response) {
  if (response.status == null) {
    return const Err(DataFailure('invoice.invalid_response'));
  }
  if (response.status != 0) {
    return Err(
      DataFailure(switch (response.message) {
        'THERE_IS_ANOTHER_OPEN_REQUEST' => 'invoice.open_request',
        _ => 'invoice.rejected',
      }),
    );
  }
  final request = response.request;
  if (request == null || request.id <= 0) {
    return const Err(DataFailure('invoice.invalid_response'));
  }
  return Success(CertificateReceipt(reference: request.id.toString()));
}
