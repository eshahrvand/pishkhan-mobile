import 'package:pishkhan_mobile/core/result/result.dart';

import '../entities/installment_debit.dart';

abstract interface class InstallmentDebitRepository {
  Future<Result<DebitCatalog>> fetchCatalog();
  Future<Result<DebitBackingInquiry>> inquire(DebitInquiryInput input);
  Future<Result<DebitReceipt>> submitPriority(DebitPriorityRequest request);
  Future<Result<DebitReceipt>> submitBacking(DebitBackingRequest request);
}
