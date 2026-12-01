// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'invoice_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Map<String, dynamic> _$InvoiceRequestDtoToJson(InvoiceRequestDto instance) =>
    <String, dynamic>{
      'deposits': instance.deposits.map((e) => e.toJson()).toList(),
      'firstName': instance.firstName,
      'lastName': instance.lastName,
      'nationalCode': instance.nationalCode,
      'mobile': instance.mobile,
      'lang': instance.lang,
      'dateFrom': instance.dateFrom,
      'dateTo': instance.dateTo,
      'province': instance.province,
      'city': instance.city,
      'postalCode': instance.postalCode,
      'address': instance.address,
      'turnOverType': instance.turnOverType,
      'receiveType': instance.receiveType,
      'latinFirstName': ?instance.latinFirstName,
      'latinLastName': ?instance.latinLastName,
      'latinFatherName': ?instance.latinFatherName,
      'latinAddress': ?instance.latinAddress,
      'passportNo': ?instance.passportNo,
      'passportExp': ?instance.passportExp,
    };

Map<String, dynamic> _$InvoiceDepositDtoToJson(InvoiceDepositDto instance) =>
    <String, dynamic>{'depositNumber': instance.depositNumber};

InvoiceResponseDto _$InvoiceResponseDtoFromJson(Map<String, dynamic> json) =>
    InvoiceResponseDto(
      status: _invoiceInteger(json['status']),
      message: json['message'] as String?,
      request: json['request'] == null
          ? null
          : InvoiceCreatedRequestDto.fromJson(
              json['request'] as Map<String, dynamic>,
            ),
    );

InvoiceCreatedRequestDto _$InvoiceCreatedRequestDtoFromJson(
  Map<String, dynamic> json,
) => InvoiceCreatedRequestDto(id: _invoiceRequiredInteger(json['id']));
