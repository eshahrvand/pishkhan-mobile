import 'dart:typed_data';

import 'package:pishkhan_mobile/core/result/failure.dart';
import 'package:pishkhan_mobile/core/result/result.dart';

import '../entities/supporter.dart';
import '../entities/supporter_csv.dart';
import '../repositories/supporter_repository.dart';

class FetchSupporterCatalogUseCase {
  const FetchSupporterCatalogUseCase(this.repository);
  final SupporterRepository repository;
  Future<Result<SupporterCatalog>> call() async {
    try {
      return await repository.fetchCatalog();
    } catch (_) {
      return const Err(UnexpectedFailure());
    }
  }
}

class InquireSupporterRecipientUseCase {
  const InquireSupporterRecipientUseCase(this.repository);
  final SupporterRepository repository;
  Future<Result<SupporterIdentity>> call(SupporterIdentityInput input) async {
    try {
      final result = await repository.inquire(input);
      return switch (result) {
        Err(:final failure) => Err(failure),
        Success(:final data) =>
          data.depositNumber == input.depositNumber &&
                  data.nationalId == input.nationalId
              ? Success(data)
              : const Err(DataFailure('supporter.recipient.unavailable')),
      };
    } catch (_) {
      return const Err(UnexpectedFailure());
    }
  }
}

class ImportSupporterCsvUseCase {
  const ImportSupporterCsvUseCase(this.repository);
  final SupporterRepository repository;
  Future<Result<SupporterImportOutcome>> call({
    required String name,
    required Uint8List bytes,
    required SupporterCatalog catalog,
    required String sourceNumber,
    required List<SupporterRecipient> existing,
    required int availableRial,
  }) async {
    try {
      final rows = parseSupporterCsv(name, bytes, catalog);
      if (rows.any(
        (row) =>
            row.input.depositNumber == sourceNumber ||
            existing.any(
              (item) => item.identity.depositNumber == row.input.depositNumber,
            ),
      )) {
        return const Err(DataFailure('supporter.recipient.duplicate'));
      }
      if (rows.fold<int>(0, (total, row) => total + row.amountRial) >
          availableRial) {
        return const Success(SupporterImportOverLimit());
      }
      final result = await repository.inquireBatch([
        for (final row in rows) row.input,
      ]);
      return switch (result) {
        Err(:final failure) => Err(failure),
        Success(:final data) =>
          data.length != rows.length ||
                  List.generate(rows.length, (index) => index).any(
                    (index) =>
                        data[index].depositNumber !=
                            rows[index].input.depositNumber ||
                        data[index].nationalId != rows[index].input.nationalId,
                  )
              ? const Err(DataFailure('supporter.recipient.unavailable'))
              : Success(
                  SupporterImported([
                    for (var index = 0; index < rows.length; index++)
                      SupporterRecipient(
                        identity: data[index],
                        amountRial: rows[index].amountRial,
                        months: rows[index].months,
                      ),
                  ]),
                ),
      };
    } on FormatException {
      return const Err(DataFailure('supporter.csv.invalid'));
    } catch (_) {
      return const Err(UnexpectedFailure());
    }
  }
}

class SubmitSupporterUseCase {
  const SubmitSupporterUseCase(this.repository);
  final SupporterRepository repository;
  Future<Result<SupporterReceipt>> call(SupporterRequest request) async {
    try {
      return await repository.submit(request);
    } catch (_) {
      return const Err(UnexpectedFailure());
    }
  }
}
