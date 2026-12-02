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
    this.depositsRelated = const [],
    this.debitCards = const [],
    this.relatedDebitCards,
    this.modernUsers = const [],
    this.relatedModernUsers,
    this.loans = const [],
    this.relatedAddresses,
    this.relatedPhoneNumbers,
    this.lastRequestTimestamp,
    this.extendCount,
    this.apid,
  });

  factory AuthResponseDto.fromJson(Map<String, dynamic> json) =>
      _$AuthResponseDtoFromJson(json);

  final int? status;
  final String? message;
  final String? token;
  final AuthCustomerDto? customer;
  final List<AuthDepositDto> deposits;
  final List<AuthRelatedDepositDto> depositsRelated;
  final List<AuthDebitCardDto> debitCards;
  final List<Map<String, dynamic>>? relatedDebitCards;
  final List<AuthModernUserDto> modernUsers;
  final List<Map<String, dynamic>>? relatedModernUsers;
  final List<Map<String, dynamic>> loans;
  final List<AuthAddressDto>? relatedAddresses;
  final List<Map<String, dynamic>>? relatedPhoneNumbers;
  final int? lastRequestTimestamp;
  final int? extendCount;
  final int? apid;
}

@JsonSerializable(createToJson: false)
class AuthCustomerDto {
  const AuthCustomerDto({
    required this.customerCode,
    required this.nationalCode,
    required this.firstName,
    required this.lastName,
    this.fatherName,
    this.birthday,
    this.customerType,
    this.gender,
    this.idNumber,
    this.idSerial,
    this.locIssue,
    this.locBirth,
    this.nationality,
    this.ostan,
    this.shahr,
    this.emergencyPhone,
    this.mobile,
    this.telephone,
    this.postalCode,
    this.address,
    this.email,
    this.shahabCode,
    this.cheque,
    this.ibank,
    this.mbank,
    this.tbank,
    this.cusJob,
    this.cusJobComment,
    this.isAlive,
    this.shahkarStatus,
    this.cellPhoneNo,
    this.addresses = const [],
  });

  factory AuthCustomerDto.fromJson(Map<String, dynamic> json) =>
      _$AuthCustomerDtoFromJson(json);

  final String customerCode;
  final String nationalCode;
  final String firstName;
  final String lastName;
  final String? fatherName;
  final String? birthday;
  final String? customerType;
  final String? gender;
  final String? idNumber;
  final String? idSerial;
  final String? locIssue;
  final String? locBirth;
  final String? nationality;
  final String? ostan;
  final String? shahr;
  final String? emergencyPhone;
  final String? mobile;
  final String? telephone;
  final String? postalCode;
  final String? address;
  final String? email;
  final String? shahabCode;
  final String? cheque;
  final String? ibank;
  final String? mbank;
  final String? tbank;
  final String? cusJob;
  final String? cusJobComment;
  final String? isAlive;
  final String? shahkarStatus;
  final String? cellPhoneNo;
  final List<AuthAddressDto> addresses;
}

@JsonSerializable(createToJson: false)
class AuthDepositDto {
  const AuthDepositDto({
    required this.depositNumber,
    this.depositeState,
    this.depType,
    this.openingDate,
    this.iban,
    this.branchCode,
    this.branchName,
    this.shahr,
    this.ostan,
    this.codeDesk,
    this.nameDesk,
    this.codeTrend,
    this.nameTrend,
    this.codeKanoon,
    this.nameKanoon,
    this.isCommercial,
    this.customers = const [],
  });

  factory AuthDepositDto.fromJson(Map<String, dynamic> json) =>
      _$AuthDepositDtoFromJson(json);

  final String depositNumber;
  final String? depositeState;
  final String? depType;
  final String? openingDate;
  final String? iban;
  final String? branchCode;
  final String? branchName;
  final String? shahr;
  final String? ostan;
  final String? codeDesk;
  final String? nameDesk;
  final String? codeTrend;
  final String? nameTrend;
  final String? codeKanoon;
  final String? nameKanoon;
  final bool? isCommercial;
  final List<AuthDepositCustomerDto> customers;
}

@JsonSerializable(createToJson: false)
class AuthRelatedDepositDto {
  const AuthRelatedDepositDto({
    this.id,
    this.nationalCode,
    required this.depositNumber,
    this.depositeState,
    this.depType,
    this.openingDate,
    this.processType,
    this.nationalId,
    this.isCommercial,
    this.customers = const [],
  });

  factory AuthRelatedDepositDto.fromJson(Map<String, dynamic> json) =>
      _$AuthRelatedDepositDtoFromJson(json);

  final String? id;
  final String? nationalCode;
  final String depositNumber;
  final String? depositeState;
  final String? depType;
  final String? openingDate;
  final String? processType;
  final String? nationalId;
  final bool? isCommercial;
  final List<AuthDepositCustomerDto> customers;
}

@JsonSerializable(createToJson: false)
class AuthDepositCustomerDto {
  const AuthDepositCustomerDto({
    this.cusDepId,
    this.customerCode,
    this.relationType,
    this.percentageShare,
    this.depositNumber,
    this.nationalCode,
    this.firstName,
    this.lastName,
  });

  factory AuthDepositCustomerDto.fromJson(Map<String, dynamic> json) =>
      _$AuthDepositCustomerDtoFromJson(json);

  final int? cusDepId;
  final int? customerCode;
  final String? relationType;
  final double? percentageShare;
  final String? depositNumber;
  final String? nationalCode;
  final String? firstName;
  final String? lastName;
}

@JsonSerializable(createToJson: false)
class AuthDebitCardDto {
  const AuthDebitCardDto({
    required this.cardNumber,
    this.ownerCardName,
    this.ownerCardLastname,
    this.ownerCardDeposnum,
    this.ownerCardDeposName,
    this.ownerCardDeposLastname,
    this.ownerCardCustomerCode,
    this.cardStatusId,
  });

  factory AuthDebitCardDto.fromJson(Map<String, dynamic> json) =>
      _$AuthDebitCardDtoFromJson(json);

  final String cardNumber;
  final String? ownerCardName;
  final String? ownerCardLastname;
  final String? ownerCardDeposnum;
  final String? ownerCardDeposName;
  final String? ownerCardDeposLastname;
  final String? ownerCardCustomerCode;
  final String? cardStatusId;
}

@JsonSerializable(createToJson: false)
class AuthModernUserDto {
  const AuthModernUserDto({
    this.nationalCode,
    this.customerCode,
    this.subsystemTypeName,
    this.lastTran,
    this.userName,
    this.authenticationTypeName,
  });

  factory AuthModernUserDto.fromJson(Map<String, dynamic> json) =>
      _$AuthModernUserDtoFromJson(json);

  final String? nationalCode;
  final String? customerCode;
  final String? subsystemTypeName;
  final String? lastTran;
  final String? userName;
  final String? authenticationTypeName;
}

@JsonSerializable(createToJson: false)
class AuthAddressDto {
  const AuthAddressDto({
    this.address,
    this.customerCode,
    this.city,
    this.province,
    this.postalCode,
    this.cellPhoneNo,
    this.postalCodeValidationState,
  });

  factory AuthAddressDto.fromJson(Map<String, dynamic> json) =>
      _$AuthAddressDtoFromJson(json);

  final String? address;
  final String? customerCode;
  final String? city;
  final String? province;
  final String? postalCode;
  final String? cellPhoneNo;
  final int? postalCodeValidationState;
}
