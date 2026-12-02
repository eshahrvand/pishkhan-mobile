// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'auth_requests.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Map<String, dynamic> _$CheckCifRequestDtoToJson(CheckCifRequestDto instance) =>
    <String, dynamic>{
      'nationalCode': instance.nationalCode,
      'ip': instance.ip,
      'mobile': instance.mobile,
      'captcha': instance.captcha,
      'sessionId': instance.sessionId,
    };

Map<String, dynamic> _$CheckSmsRequestDtoToJson(CheckSmsRequestDto instance) =>
    <String, dynamic>{'code': instance.code};

AuthResponseDto _$AuthResponseDtoFromJson(Map<String, dynamic> json) =>
    AuthResponseDto(
      status: (json['status'] as num?)?.toInt(),
      message: json['message'] as String?,
      token: json['token'] as String?,
      customer: json['customer'] == null
          ? null
          : AuthCustomerDto.fromJson(json['customer'] as Map<String, dynamic>),
      deposits:
          (json['deposits'] as List<dynamic>?)
              ?.map((e) => AuthDepositDto.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
      depositsRelated:
          (json['depositsRelated'] as List<dynamic>?)
              ?.map(
                (e) =>
                    AuthRelatedDepositDto.fromJson(e as Map<String, dynamic>),
              )
              .toList() ??
          const [],
      debitCards:
          (json['debitCards'] as List<dynamic>?)
              ?.map((e) => AuthDebitCardDto.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
      relatedDebitCards: (json['relatedDebitCards'] as List<dynamic>?)
          ?.map((e) => e as Map<String, dynamic>)
          .toList(),
      modernUsers:
          (json['modernUsers'] as List<dynamic>?)
              ?.map(
                (e) => AuthModernUserDto.fromJson(e as Map<String, dynamic>),
              )
              .toList() ??
          const [],
      relatedModernUsers: (json['relatedModernUsers'] as List<dynamic>?)
          ?.map((e) => e as Map<String, dynamic>)
          .toList(),
      loans:
          (json['loans'] as List<dynamic>?)
              ?.map((e) => e as Map<String, dynamic>)
              .toList() ??
          const [],
      relatedAddresses: (json['relatedAddresses'] as List<dynamic>?)
          ?.map((e) => AuthAddressDto.fromJson(e as Map<String, dynamic>))
          .toList(),
      relatedPhoneNumbers: (json['relatedPhoneNumbers'] as List<dynamic>?)
          ?.map((e) => e as Map<String, dynamic>)
          .toList(),
      lastRequestTimestamp: (json['lastRequestTimestamp'] as num?)?.toInt(),
      extendCount: (json['extendCount'] as num?)?.toInt(),
      apid: (json['apid'] as num?)?.toInt(),
    );

AuthCustomerDto _$AuthCustomerDtoFromJson(Map<String, dynamic> json) =>
    AuthCustomerDto(
      customerCode: json['customerCode'] as String,
      nationalCode: json['nationalCode'] as String,
      firstName: json['firstName'] as String,
      lastName: json['lastName'] as String,
      fatherName: json['fatherName'] as String?,
      birthday: json['birthday'] as String?,
      customerType: json['customerType'] as String?,
      gender: json['gender'] as String?,
      idNumber: json['idNumber'] as String?,
      idSerial: json['idSerial'] as String?,
      locIssue: json['locIssue'] as String?,
      locBirth: json['locBirth'] as String?,
      nationality: json['nationality'] as String?,
      ostan: json['ostan'] as String?,
      shahr: json['shahr'] as String?,
      emergencyPhone: json['emergencyPhone'] as String?,
      mobile: json['mobile'] as String?,
      telephone: json['telephone'] as String?,
      postalCode: json['postalCode'] as String?,
      address: json['address'] as String?,
      email: json['email'] as String?,
      shahabCode: json['shahabCode'] as String?,
      cheque: json['cheque'] as String?,
      ibank: json['ibank'] as String?,
      mbank: json['mbank'] as String?,
      tbank: json['tbank'] as String?,
      cusJob: json['cusJob'] as String?,
      cusJobComment: json['cusJobComment'] as String?,
      isAlive: json['isAlive'] as String?,
      shahkarStatus: json['shahkarStatus'] as String?,
      cellPhoneNo: json['cellPhoneNo'] as String?,
      addresses:
          (json['addresses'] as List<dynamic>?)
              ?.map((e) => AuthAddressDto.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
    );

AuthDepositDto _$AuthDepositDtoFromJson(Map<String, dynamic> json) =>
    AuthDepositDto(
      depositNumber: json['depositNumber'] as String,
      depositeState: json['depositeState'] as String?,
      depType: json['depType'] as String?,
      openingDate: json['openingDate'] as String?,
      iban: json['iban'] as String?,
      branchCode: json['branchCode'] as String?,
      branchName: json['branchName'] as String?,
      shahr: json['shahr'] as String?,
      ostan: json['ostan'] as String?,
      codeDesk: json['codeDesk'] as String?,
      nameDesk: json['nameDesk'] as String?,
      codeTrend: json['codeTrend'] as String?,
      nameTrend: json['nameTrend'] as String?,
      codeKanoon: json['codeKanoon'] as String?,
      nameKanoon: json['nameKanoon'] as String?,
      isCommercial: json['isCommercial'] as bool?,
      customers:
          (json['customers'] as List<dynamic>?)
              ?.map(
                (e) =>
                    AuthDepositCustomerDto.fromJson(e as Map<String, dynamic>),
              )
              .toList() ??
          const [],
    );

AuthRelatedDepositDto _$AuthRelatedDepositDtoFromJson(
  Map<String, dynamic> json,
) => AuthRelatedDepositDto(
  id: json['id'] as String?,
  nationalCode: json['nationalCode'] as String?,
  depositNumber: json['depositNumber'] as String,
  depositeState: json['depositeState'] as String?,
  depType: json['depType'] as String?,
  openingDate: json['openingDate'] as String?,
  processType: json['processType'] as String?,
  nationalId: json['nationalId'] as String?,
  isCommercial: json['isCommercial'] as bool?,
  customers:
      (json['customers'] as List<dynamic>?)
          ?.map(
            (e) => AuthDepositCustomerDto.fromJson(e as Map<String, dynamic>),
          )
          .toList() ??
      const [],
);

AuthDepositCustomerDto _$AuthDepositCustomerDtoFromJson(
  Map<String, dynamic> json,
) => AuthDepositCustomerDto(
  cusDepId: (json['cusDepId'] as num?)?.toInt(),
  customerCode: (json['customerCode'] as num?)?.toInt(),
  relationType: json['relationType'] as String?,
  percentageShare: (json['percentageShare'] as num?)?.toDouble(),
  depositNumber: json['depositNumber'] as String?,
  nationalCode: json['nationalCode'] as String?,
  firstName: json['firstName'] as String?,
  lastName: json['lastName'] as String?,
);

AuthDebitCardDto _$AuthDebitCardDtoFromJson(Map<String, dynamic> json) =>
    AuthDebitCardDto(
      cardNumber: json['cardNumber'] as String,
      ownerCardName: json['ownerCardName'] as String?,
      ownerCardLastname: json['ownerCardLastname'] as String?,
      ownerCardDeposnum: json['ownerCardDeposnum'] as String?,
      ownerCardDeposName: json['ownerCardDeposName'] as String?,
      ownerCardDeposLastname: json['ownerCardDeposLastname'] as String?,
      ownerCardCustomerCode: json['ownerCardCustomerCode'] as String?,
      cardStatusId: json['cardStatusId'] as String?,
    );

AuthModernUserDto _$AuthModernUserDtoFromJson(Map<String, dynamic> json) =>
    AuthModernUserDto(
      nationalCode: json['nationalCode'] as String?,
      customerCode: json['customerCode'] as String?,
      subsystemTypeName: json['subsystemTypeName'] as String?,
      lastTran: json['lastTran'] as String?,
      userName: json['userName'] as String?,
      authenticationTypeName: json['authenticationTypeName'] as String?,
    );

AuthAddressDto _$AuthAddressDtoFromJson(Map<String, dynamic> json) =>
    AuthAddressDto(
      address: json['address'] as String?,
      customerCode: json['customerCode'] as String?,
      city: json['city'] as String?,
      province: json['province'] as String?,
      postalCode: json['postalCode'] as String?,
      cellPhoneNo: json['cellPhoneNo'] as String?,
      postalCodeValidationState: (json['postalCodeValidationState'] as num?)
          ?.toInt(),
    );
