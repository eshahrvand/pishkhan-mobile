import 'package:equatable/equatable.dart';

/// Complete validated `check-sms` payload persisted alongside [SessionCustomer],
/// excluding the authentication token owned by `AccessTokenStore`.
class CustomerSessionData extends Equatable {
  CustomerSessionData({
    required this.customer,
    Iterable<SessionDepositDetails> deposits = const [],
    Iterable<SessionRelatedDeposit> depositsRelated = const [],
    Iterable<SessionDebitCard> debitCards = const [],
    Iterable<Map<String, dynamic>>? relatedDebitCards,
    Iterable<SessionModernUser> modernUsers = const [],
    Iterable<Map<String, dynamic>>? relatedModernUsers,
    Iterable<Map<String, dynamic>> loans = const [],
    Iterable<SessionCustomerAddress>? relatedAddresses,
    Iterable<Map<String, dynamic>>? relatedPhoneNumbers,
    this.lastRequestTimestamp,
    this.extendCount,
    this.apid,
  }) : deposits = List.unmodifiable(deposits),
       depositsRelated = List.unmodifiable(depositsRelated),
       debitCards = List.unmodifiable(debitCards),
       relatedDebitCards = relatedDebitCards == null
           ? null
           : List.unmodifiable(_freezeMaps(relatedDebitCards)),
       modernUsers = List.unmodifiable(modernUsers),
       relatedModernUsers = relatedModernUsers == null
           ? null
           : List.unmodifiable(_freezeMaps(relatedModernUsers)),
       loans = List.unmodifiable(_freezeMaps(loans)),
       relatedAddresses = relatedAddresses == null
           ? null
           : List.unmodifiable(relatedAddresses),
       relatedPhoneNumbers = relatedPhoneNumbers == null
           ? null
           : List.unmodifiable(_freezeMaps(relatedPhoneNumbers));

  factory CustomerSessionData.fromJson(Map<String, dynamic> json) {
    return CustomerSessionData(
      customer: SessionCustomerProfile.fromJson(
        json['customer'] as Map<String, dynamic>,
      ),
      deposits: _decodeList(
        json['deposits'],
        SessionDepositDetails.fromJson,
      ),
      depositsRelated: _decodeList(
        json['depositsRelated'],
        SessionRelatedDeposit.fromJson,
      ),
      debitCards: _decodeList(
        json['debitCards'],
        SessionDebitCard.fromJson,
      ),
      relatedDebitCards: _decodeNullableMaps(json['relatedDebitCards']),
      modernUsers: _decodeList(
        json['modernUsers'],
        SessionModernUser.fromJson,
      ),
      relatedModernUsers: _decodeNullableMaps(json['relatedModernUsers']),
      loans: _decodeMaps(json['loans']),
      relatedAddresses: _decodeNullableList(
        json['relatedAddresses'],
        SessionCustomerAddress.fromJson,
      ),
      relatedPhoneNumbers: _decodeNullableMaps(json['relatedPhoneNumbers']),
      lastRequestTimestamp: (json['lastRequestTimestamp'] as num?)?.toInt(),
      extendCount: (json['extendCount'] as num?)?.toInt(),
      apid: (json['apid'] as num?)?.toInt(),
    );
  }

  final SessionCustomerProfile customer;
  final List<SessionDepositDetails> deposits;
  final List<SessionRelatedDeposit> depositsRelated;
  final List<SessionDebitCard> debitCards;
  final List<Map<String, dynamic>>? relatedDebitCards;
  final List<SessionModernUser> modernUsers;
  final List<Map<String, dynamic>>? relatedModernUsers;
  final List<Map<String, dynamic>> loans;
  final List<SessionCustomerAddress>? relatedAddresses;
  final List<Map<String, dynamic>>? relatedPhoneNumbers;
  final int? lastRequestTimestamp;
  final int? extendCount;
  final int? apid;

  Map<String, dynamic> toJson() => {
    'customer': customer.toJson(),
    'deposits': [for (final item in deposits) item.toJson()],
    'depositsRelated': [for (final item in depositsRelated) item.toJson()],
    'debitCards': [for (final item in debitCards) item.toJson()],
    'relatedDebitCards': relatedDebitCards,
    'modernUsers': [for (final item in modernUsers) item.toJson()],
    'relatedModernUsers': relatedModernUsers,
    'loans': loans,
    'relatedAddresses': relatedAddresses == null
        ? null
        : [for (final item in relatedAddresses!) item.toJson()],
    'relatedPhoneNumbers': relatedPhoneNumbers,
    'lastRequestTimestamp': lastRequestTimestamp,
    'extendCount': extendCount,
    'apid': apid,
  };

  @override
  bool get stringify => false;

  @override
  List<Object?> get props => [
    customer,
    deposits,
    depositsRelated,
    debitCards,
    relatedDebitCards,
    modernUsers,
    relatedModernUsers,
    loans,
    relatedAddresses,
    relatedPhoneNumbers,
    lastRequestTimestamp,
    extendCount,
    apid,
  ];
}

class SessionCustomerProfile extends Equatable {
  SessionCustomerProfile({
    required this.customerCode,
    required this.firstName,
    required this.lastName,
    required this.nationalCode,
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
    Iterable<SessionCustomerAddress> addresses = const [],
  }) : addresses = List.unmodifiable(addresses);

  factory SessionCustomerProfile.fromJson(Map<String, dynamic> json) {
    return SessionCustomerProfile(
      customerCode: json['customerCode'] as String,
      firstName: json['firstName'] as String,
      lastName: json['lastName'] as String,
      nationalCode: json['nationalCode'] as String,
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
      addresses: _decodeList(
        json['addresses'],
        SessionCustomerAddress.fromJson,
      ),
    );
  }

  final String customerCode;
  final String firstName;
  final String lastName;
  final String nationalCode;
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
  final List<SessionCustomerAddress> addresses;

  Map<String, dynamic> toJson() => {
    'customerCode': customerCode,
    'firstName': firstName,
    'lastName': lastName,
    'nationalCode': nationalCode,
    'fatherName': fatherName,
    'birthday': birthday,
    'customerType': customerType,
    'gender': gender,
    'idNumber': idNumber,
    'idSerial': idSerial,
    'locIssue': locIssue,
    'locBirth': locBirth,
    'nationality': nationality,
    'ostan': ostan,
    'shahr': shahr,
    'emergencyPhone': emergencyPhone,
    'mobile': mobile,
    'telephone': telephone,
    'postalCode': postalCode,
    'address': address,
    'email': email,
    'shahabCode': shahabCode,
    'cheque': cheque,
    'ibank': ibank,
    'mbank': mbank,
    'tbank': tbank,
    'cusJob': cusJob,
    'cusJobComment': cusJobComment,
    'isAlive': isAlive,
    'shahkarStatus': shahkarStatus,
    'cellPhoneNo': cellPhoneNo,
    'addresses': [for (final item in addresses) item.toJson()],
  };

  @override
  bool get stringify => false;

  @override
  List<Object?> get props => [
    customerCode,
    firstName,
    lastName,
    nationalCode,
    fatherName,
    birthday,
    customerType,
    gender,
    idNumber,
    idSerial,
    locIssue,
    locBirth,
    nationality,
    ostan,
    shahr,
    emergencyPhone,
    mobile,
    telephone,
    postalCode,
    address,
    email,
    shahabCode,
    cheque,
    ibank,
    mbank,
    tbank,
    cusJob,
    cusJobComment,
    isAlive,
    shahkarStatus,
    cellPhoneNo,
    addresses,
  ];
}

class SessionCustomerAddress extends Equatable {
  const SessionCustomerAddress({
    this.address,
    this.customerCode,
    this.city,
    this.province,
    this.postalCode,
    this.cellPhoneNo,
    this.postalCodeValidationState,
  });

  factory SessionCustomerAddress.fromJson(Map<String, dynamic> json) {
    return SessionCustomerAddress(
      address: json['address'] as String?,
      customerCode: json['customerCode'] as String?,
      city: json['city'] as String?,
      province: json['province'] as String?,
      postalCode: json['postalCode'] as String?,
      cellPhoneNo: json['cellPhoneNo'] as String?,
      postalCodeValidationState:
          (json['postalCodeValidationState'] as num?)?.toInt(),
    );
  }

  final String? address;
  final String? customerCode;
  final String? city;
  final String? province;
  final String? postalCode;
  final String? cellPhoneNo;
  final int? postalCodeValidationState;

  Map<String, dynamic> toJson() => {
    'address': address,
    'customerCode': customerCode,
    'city': city,
    'province': province,
    'postalCode': postalCode,
    'cellPhoneNo': cellPhoneNo,
    'postalCodeValidationState': postalCodeValidationState,
  };

  @override
  bool get stringify => false;

  @override
  List<Object?> get props => [
    address,
    customerCode,
    city,
    province,
    postalCode,
    cellPhoneNo,
    postalCodeValidationState,
  ];
}

class SessionDepositDetails extends Equatable {
  SessionDepositDetails({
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
    Iterable<SessionDepositCustomer> customers = const [],
  }) : customers = List.unmodifiable(customers);

  factory SessionDepositDetails.fromJson(Map<String, dynamic> json) {
    return SessionDepositDetails(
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
      customers: _decodeList(
        json['customers'],
        SessionDepositCustomer.fromJson,
      ),
    );
  }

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
  final List<SessionDepositCustomer> customers;

  Map<String, dynamic> toJson() => {
    'depositNumber': depositNumber,
    'depositeState': depositeState,
    'depType': depType,
    'openingDate': openingDate,
    'iban': iban,
    'branchCode': branchCode,
    'branchName': branchName,
    'shahr': shahr,
    'ostan': ostan,
    'codeDesk': codeDesk,
    'nameDesk': nameDesk,
    'codeTrend': codeTrend,
    'nameTrend': nameTrend,
    'codeKanoon': codeKanoon,
    'nameKanoon': nameKanoon,
    'isCommercial': isCommercial,
    'customers': [for (final item in customers) item.toJson()],
  };

  @override
  bool get stringify => false;

  @override
  List<Object?> get props => [
    depositNumber,
    depositeState,
    depType,
    openingDate,
    iban,
    branchCode,
    branchName,
    shahr,
    ostan,
    codeDesk,
    nameDesk,
    codeTrend,
    nameTrend,
    codeKanoon,
    nameKanoon,
    isCommercial,
    customers,
  ];
}

class SessionRelatedDeposit extends Equatable {
  SessionRelatedDeposit({
    this.id,
    this.nationalCode,
    required this.depositNumber,
    this.depositeState,
    this.depType,
    this.openingDate,
    this.processType,
    this.nationalId,
    this.isCommercial,
    Iterable<SessionDepositCustomer> customers = const [],
  }) : customers = List.unmodifiable(customers);

  factory SessionRelatedDeposit.fromJson(Map<String, dynamic> json) {
    return SessionRelatedDeposit(
      id: json['id'] as String?,
      nationalCode: json['nationalCode'] as String?,
      depositNumber: json['depositNumber'] as String,
      depositeState: json['depositeState'] as String?,
      depType: json['depType'] as String?,
      openingDate: json['openingDate'] as String?,
      processType: json['processType'] as String?,
      nationalId: json['nationalId'] as String?,
      isCommercial: json['isCommercial'] as bool?,
      customers: _decodeList(
        json['customers'],
        SessionDepositCustomer.fromJson,
      ),
    );
  }

  final String? id;
  final String? nationalCode;
  final String depositNumber;
  final String? depositeState;
  final String? depType;
  final String? openingDate;
  final String? processType;
  final String? nationalId;
  final bool? isCommercial;
  final List<SessionDepositCustomer> customers;

  Map<String, dynamic> toJson() => {
    'id': id,
    'nationalCode': nationalCode,
    'depositNumber': depositNumber,
    'depositeState': depositeState,
    'depType': depType,
    'openingDate': openingDate,
    'processType': processType,
    'nationalId': nationalId,
    'isCommercial': isCommercial,
    'customers': [for (final item in customers) item.toJson()],
  };

  @override
  bool get stringify => false;

  @override
  List<Object?> get props => [
    id,
    nationalCode,
    depositNumber,
    depositeState,
    depType,
    openingDate,
    processType,
    nationalId,
    isCommercial,
    customers,
  ];
}

class SessionDepositCustomer extends Equatable {
  const SessionDepositCustomer({
    this.cusDepId,
    this.customerCode,
    this.relationType,
    this.percentageShare,
    this.depositNumber,
    this.nationalCode,
    this.firstName,
    this.lastName,
  });

  factory SessionDepositCustomer.fromJson(Map<String, dynamic> json) {
    return SessionDepositCustomer(
      cusDepId: (json['cusDepId'] as num?)?.toInt(),
      customerCode: (json['customerCode'] as num?)?.toInt(),
      relationType: json['relationType'] as String?,
      percentageShare: (json['percentageShare'] as num?)?.toDouble(),
      depositNumber: json['depositNumber'] as String?,
      nationalCode: json['nationalCode'] as String?,
      firstName: json['firstName'] as String?,
      lastName: json['lastName'] as String?,
    );
  }

  final int? cusDepId;
  final int? customerCode;
  final String? relationType;
  final double? percentageShare;
  final String? depositNumber;
  final String? nationalCode;
  final String? firstName;
  final String? lastName;

  Map<String, dynamic> toJson() => {
    'cusDepId': cusDepId,
    'customerCode': customerCode,
    'relationType': relationType,
    'percentageShare': percentageShare,
    'depositNumber': depositNumber,
    'nationalCode': nationalCode,
    'firstName': firstName,
    'lastName': lastName,
  };

  @override
  bool get stringify => false;

  @override
  List<Object?> get props => [
    cusDepId,
    customerCode,
    relationType,
    percentageShare,
    depositNumber,
    nationalCode,
    firstName,
    lastName,
  ];
}

class SessionDebitCard extends Equatable {
  const SessionDebitCard({
    required this.cardNumber,
    this.ownerCardName,
    this.ownerCardLastname,
    this.ownerCardDeposnum,
    this.ownerCardDeposName,
    this.ownerCardDeposLastname,
    this.ownerCardCustomerCode,
    this.cardStatusId,
  });

  factory SessionDebitCard.fromJson(Map<String, dynamic> json) {
    return SessionDebitCard(
      cardNumber: json['cardNumber'] as String,
      ownerCardName: json['ownerCardName'] as String?,
      ownerCardLastname: json['ownerCardLastname'] as String?,
      ownerCardDeposnum: json['ownerCardDeposnum'] as String?,
      ownerCardDeposName: json['ownerCardDeposName'] as String?,
      ownerCardDeposLastname: json['ownerCardDeposLastname'] as String?,
      ownerCardCustomerCode: json['ownerCardCustomerCode'] as String?,
      cardStatusId: json['cardStatusId'] as String?,
    );
  }

  final String cardNumber;
  final String? ownerCardName;
  final String? ownerCardLastname;
  final String? ownerCardDeposnum;
  final String? ownerCardDeposName;
  final String? ownerCardDeposLastname;
  final String? ownerCardCustomerCode;
  final String? cardStatusId;

  Map<String, dynamic> toJson() => {
    'cardNumber': cardNumber,
    'ownerCardName': ownerCardName,
    'ownerCardLastname': ownerCardLastname,
    'ownerCardDeposnum': ownerCardDeposnum,
    'ownerCardDeposName': ownerCardDeposName,
    'ownerCardDeposLastname': ownerCardDeposLastname,
    'ownerCardCustomerCode': ownerCardCustomerCode,
    'cardStatusId': cardStatusId,
  };

  @override
  bool get stringify => false;

  @override
  List<Object?> get props => [
    cardNumber,
    ownerCardName,
    ownerCardLastname,
    ownerCardDeposnum,
    ownerCardDeposName,
    ownerCardDeposLastname,
    ownerCardCustomerCode,
    cardStatusId,
  ];
}

class SessionModernUser extends Equatable {
  const SessionModernUser({
    this.nationalCode,
    this.customerCode,
    this.subsystemTypeName,
    this.lastTran,
    this.userName,
    this.authenticationTypeName,
  });

  factory SessionModernUser.fromJson(Map<String, dynamic> json) {
    return SessionModernUser(
      nationalCode: json['nationalCode'] as String?,
      customerCode: json['customerCode'] as String?,
      subsystemTypeName: json['subsystemTypeName'] as String?,
      lastTran: json['lastTran'] as String?,
      userName: json['userName'] as String?,
      authenticationTypeName: json['authenticationTypeName'] as String?,
    );
  }

  final String? nationalCode;
  final String? customerCode;
  final String? subsystemTypeName;
  final String? lastTran;
  final String? userName;
  final String? authenticationTypeName;

  Map<String, dynamic> toJson() => {
    'nationalCode': nationalCode,
    'customerCode': customerCode,
    'subsystemTypeName': subsystemTypeName,
    'lastTran': lastTran,
    'userName': userName,
    'authenticationTypeName': authenticationTypeName,
  };

  @override
  bool get stringify => false;

  @override
  List<Object?> get props => [
    nationalCode,
    customerCode,
    subsystemTypeName,
    lastTran,
    userName,
    authenticationTypeName,
  ];
}

List<T> _decodeList<T>(
  Object? raw,
  T Function(Map<String, dynamic> json) fromJson,
) {
  if (raw is! List) return const [];
  return [
    for (final item in raw) fromJson(Map<String, dynamic>.from(item as Map)),
  ];
}

List<T>? _decodeNullableList<T>(
  Object? raw,
  T Function(Map<String, dynamic> json) fromJson,
) {
  if (raw == null) return null;
  return _decodeList(raw, fromJson);
}

List<Map<String, dynamic>> _decodeMaps(Object? raw) {
  if (raw is! List) return const [];
  return [
    for (final item in raw) Map<String, dynamic>.from(item as Map),
  ];
}

List<Map<String, dynamic>>? _decodeNullableMaps(Object? raw) {
  if (raw == null) return null;
  return _decodeMaps(raw);
}

Iterable<Map<String, dynamic>> _freezeMaps(
  Iterable<Map<String, dynamic>> items,
) sync* {
  for (final item in items) {
    yield Map<String, dynamic>.unmodifiable(Map<String, dynamic>.from(item));
  }
}
