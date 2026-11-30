import 'dart:convert';
import 'dart:typed_data';

import 'package:pishkhan_mobile/core/validators/national_code_validator.dart';

import 'supporter.dart';

const supporterCsvMaximumBytes = 102400;
const supporterCsvTemplate =
    'deposit_number,national_id,amount_rial,months\r\n10.234567.1,0081234562,1000000000,10\r\n10.234567.2,0081234570,1000000000,12\r\n';

class SupporterCsvRow {
  const SupporterCsvRow(this.input, this.amountRial, this.months);
  final SupporterIdentityInput input;
  final int amountRial;
  final int months;
}

/// Strict UTF-8 CSV, including BOM, escaped quotes and CRLF. The schema keeps
/// account/national-code values as strings, preserving their leading zeroes.
List<SupporterCsvRow> parseSupporterCsv(
  String name,
  Uint8List bytes,
  SupporterCatalog catalog,
) {
  if (!name.toLowerCase().endsWith('.csv') ||
      bytes.isEmpty ||
      bytes.length > supporterCsvMaximumBytes) {
    throw const FormatException('supporter.csv.invalid');
  }
  final text = utf8.decode(bytes).replaceFirst(RegExp(r'^\uFEFF'), '');
  final rows = <List<String>>[];
  var row = <String>[];
  var field = StringBuffer();
  var quoted = false;
  var quoteClosed = false;
  for (var i = 0; i < text.length; i++) {
    final char = text[i];
    if (quoted) {
      if (char == '"') {
        if (i + 1 < text.length && text[i + 1] == '"') {
          field.write('"');
          i++;
        } else {
          quoted = false;
          quoteClosed = true;
        }
      } else {
        field.write(char);
      }
    } else if (char == '"') {
      if (field.isNotEmpty || quoteClosed) {
        throw const FormatException('supporter.csv.invalid');
      }
      quoted = true;
    } else if (char == ',' || char == '\n' || char == '\r') {
      row.add(field.toString());
      field = StringBuffer();
      quoteClosed = false;
      if (char != ',') {
        if (row.any((item) => item.trim().isNotEmpty)) {
          rows.add(row);
        }
        row = [];
        if (char == '\r' && i + 1 < text.length && text[i + 1] == '\n') {
          i++;
        }
      }
    } else {
      if (quoteClosed) {
        throw const FormatException('supporter.csv.invalid');
      }
      field.write(char);
    }
  }
  if (quoted) {
    throw const FormatException('supporter.csv.invalid');
  }
  row.add(field.toString());
  if (row.any((item) => item.trim().isNotEmpty)) {
    rows.add(row);
  }
  if (rows.length < 2 ||
      rows.first.length != 4 ||
      rows.first.map((item) => item.trim()).join(',') !=
          'deposit_number,national_id,amount_rial,months') {
    throw const FormatException('supporter.csv.invalid');
  }
  final deposits = <String>{};
  return [
    for (final values in rows.skip(1))
      _parseSupporterRow(values, catalog, deposits),
  ];
}

SupporterCsvRow _parseSupporterRow(
  List<String> values,
  SupporterCatalog catalog,
  Set<String> deposits,
) {
  if (values.length != 4) {
    throw const FormatException('supporter.csv.invalid');
  }
  final deposit = normalizeSupporterDigits(values[0]);
  final nationalId = normalizeSupporterDigits(values[1]);
  final rawAmount = normalizeSupporterDigits(values[2]);
  final amount =
      RegExp(r'^(?:[0-9]+|[0-9]{1,3}(?:,[0-9]{3})+)$').hasMatch(rawAmount)
      ? int.tryParse(rawAmount.replaceAll(',', ''))
      : null;
  final months = int.tryParse(normalizeSupporterDigits(values[3]));
  if (!isSupporterDepositValid(deposit) ||
      !NationalCodeValidator.isValid(nationalId) ||
      !deposits.add(deposit) ||
      amount == null ||
      amount < catalog.minimumRial ||
      amount % catalog.amountStepRial != 0 ||
      months == null ||
      months < catalog.minimumMonths ||
      months > catalog.maximumMonths) {
    throw const FormatException('supporter.csv.invalid');
  }
  return SupporterCsvRow(
    SupporterIdentityInput(depositNumber: deposit, nationalId: nationalId),
    amount,
    months,
  );
}

Uint8List supporterTemplateBytes() =>
    Uint8List.fromList(utf8.encode(supporterCsvTemplate));
