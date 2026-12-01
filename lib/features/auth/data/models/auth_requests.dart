import 'package:json_annotation/json_annotation.dart';

part 'auth_requests.g.dart';

/// Provisional bank contract supplied by the owner; replace from bank OpenAPI.
@JsonSerializable(createFactory: false)
class CheckCifRequestDto {
  const CheckCifRequestDto({
    required this.nationalCode,
    required this.ip,
    required this.mobile,
    required this.captcha,
    required this.sessionId,
  });

  final String nationalCode;
  final String ip;
  final String mobile;
  final String captcha;
  final String sessionId;

  Map<String, dynamic> toJson() => _$CheckCifRequestDtoToJson(this);
}

@JsonSerializable(createFactory: false)
class CheckSmsRequestDto {
  const CheckSmsRequestDto({required this.code});

  final String code;

  Map<String, dynamic> toJson() => _$CheckSmsRequestDtoToJson(this);
}

@JsonSerializable(createToJson: false)
class AuthResponseDto {
  const AuthResponseDto({
    this.status,
    this.message,
    this.token,
    this.customer,
    this.deposits = const [],
  });

  factory AuthResponseDto.fromJson(Map<String, dynamic> json) =>
      _$AuthResponseDtoFromJson(json);

  final int? status;
  final String? message;
  final String? token;
  final AuthCustomerDto? customer;
  final List<AuthDepositDto> deposits;
}

@JsonSerializable(createToJson: false)
class AuthCustomerDto {
  const AuthCustomerDto({
    required this.customerCode,
    required this.nationalCode,
    required this.firstName,
    required this.lastName,
    this.mobile,
    this.cellPhoneNo,
    this.address,
    this.postalCode,
    this.ostan,
    this.shahr,
    this.addresses = const [],
  });

  factory AuthCustomerDto.fromJson(Map<String, dynamic> json) =>
      _$AuthCustomerDtoFromJson(json);

  final String customerCode;
  final String nationalCode;
  final String firstName;
  final String lastName;
  final String? mobile, cellPhoneNo, address, postalCode, ostan, shahr;
  final List<AuthAddressDto> addresses;
}

@JsonSerializable(createToJson: false)
class AuthDepositDto {
  const AuthDepositDto({required this.depositNumber});
  factory AuthDepositDto.fromJson(Map<String, dynamic> json) =>
      _$AuthDepositDtoFromJson(json);
  final String depositNumber;
}

@JsonSerializable(createToJson: false)
class AuthAddressDto {
  const AuthAddressDto({
    this.address,
    this.postalCode,
    this.cellPhoneNo,
    this.city,
    this.province,
  });
  factory AuthAddressDto.fromJson(Map<String, dynamic> json) =>
      _$AuthAddressDtoFromJson(json);
  final String? address, postalCode, cellPhoneNo, city, province;
}
