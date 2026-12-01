import 'package:json_annotation/json_annotation.dart';

part 'invoice_dto.g.dart';

/// Provisional contract supplied by the owner. Replace from bank OpenAPI when available.
@JsonSerializable(
  createFactory: false,
  includeIfNull: false,
  explicitToJson: true,
)
class InvoiceRequestDto {
  const InvoiceRequestDto({
    required this.deposits,
    required this.firstName,
    required this.lastName,
    required this.nationalCode,
    required this.mobile,
    required this.lang,
    required this.dateFrom,
    required this.dateTo,
    required this.province,
    required this.city,
    required this.postalCode,
    required this.address,
    required this.turnOverType,
    this.receiveType = 'Post',
    this.latinFirstName,
    this.latinLastName,
    this.latinFatherName,
    this.latinAddress,
    this.passportNo,
    this.passportExp,
  });

  final List<InvoiceDepositDto> deposits;
  final String firstName, lastName, nationalCode, mobile;
  final String lang, dateFrom, dateTo, province, city, postalCode, address;
  final String turnOverType, receiveType;
  final String? latinFirstName, latinLastName, latinFatherName, latinAddress;
  final String? passportNo, passportExp;

  Map<String, dynamic> toJson() => _$InvoiceRequestDtoToJson(this);
}

@JsonSerializable(createFactory: false)
class InvoiceDepositDto {
  const InvoiceDepositDto({required this.depositNumber});
  final String depositNumber;
  Map<String, dynamic> toJson() => _$InvoiceDepositDtoToJson(this);
}

/// Only fields consumed by this operation are decoded; DTOs stay in Data.
@JsonSerializable(createToJson: false)
class InvoiceResponseDto {
  const InvoiceResponseDto({this.status, this.message, this.request});
  factory InvoiceResponseDto.fromJson(Map<String, dynamic> json) =>
      _$InvoiceResponseDtoFromJson(json);

  @JsonKey(fromJson: _invoiceInteger)
  final int? status;
  final String? message;
  final InvoiceCreatedRequestDto? request;
}

@JsonSerializable(createToJson: false)
class InvoiceCreatedRequestDto {
  const InvoiceCreatedRequestDto({required this.id});
  factory InvoiceCreatedRequestDto.fromJson(Map<String, dynamic> json) =>
      _$InvoiceCreatedRequestDtoFromJson(json);
  @JsonKey(fromJson: _invoiceRequiredInteger)
  final int id;
}

int? _invoiceInteger(Object? value) => value as int?;
int _invoiceRequiredInteger(Object? value) => value as int;
