import 'package:pishkhan_mobile/core/result/result.dart';

import '../entities/supporter.dart';

abstract interface class SupporterRepository {
  Future<Result<SupporterCatalog>> fetchCatalog();
  Future<Result<SupporterIdentity>> inquire(SupporterIdentityInput input);
  Future<Result<List<SupporterIdentity>>> inquireBatch(
    List<SupporterIdentityInput> inputs,
  );
  Future<Result<SupporterReceipt>> submit(SupporterRequest request);
}
