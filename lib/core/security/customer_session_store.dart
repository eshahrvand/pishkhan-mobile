import 'package:equatable/equatable.dart';

import 'customer_session_data.dart';

export 'customer_session_data.dart';

/// Validated login identity for the active, time-limited session.
class SessionCustomer extends Equatable {
  SessionCustomer({
    required this.firstName,
    required this.lastName,
    required this.nationalCode,
    required this.mobile,
    Iterable<SessionDeposit> deposits = const [],
    Iterable<SessionAddress> addresses = const [],
  }) : deposits = List.unmodifiable(deposits),
       addresses = List.unmodifiable(addresses);

  factory SessionCustomer.fromJson(Map<String, dynamic> json) =>
      SessionCustomer(
        firstName: json['firstName'] as String,
        lastName: json['lastName'] as String,
        nationalCode: json['nationalCode'] as String,
        mobile: json['mobile'] as String,
        deposits: (json['deposits'] as List).map(
          (item) => SessionDeposit(number: (item as Map)['number'] as String),
        ),
        addresses: (json['addresses'] as List).map((item) {
          final address = item as Map;
          return SessionAddress(
            detail: address['detail'] as String,
            postalCode: address['postalCode'] as String,
            phoneNumber: address['phoneNumber'] as String,
            city: address['city'] as String?,
            province: address['province'] as String?,
          );
        }),
      );

  Map<String, dynamic> toJson() => {
    'firstName': firstName,
    'lastName': lastName,
    'nationalCode': nationalCode,
    'mobile': mobile,
    'deposits': [
      for (final item in deposits) {'number': item.number},
    ],
    'addresses': [
      for (final item in addresses)
        {
          'detail': item.detail,
          'postalCode': item.postalCode,
          'phoneNumber': item.phoneNumber,
          'city': item.city,
          'province': item.province,
        },
    ],
  };

  final String firstName, lastName, nationalCode, mobile;
  final List<SessionDeposit> deposits;
  final List<SessionAddress> addresses;

  @override
  bool get stringify => false;

  @override
  List<Object?> get props => [
    firstName,
    lastName,
    nationalCode,
    mobile,
    deposits,
    addresses,
  ];
}

class SessionDeposit extends Equatable {
  const SessionDeposit({required this.number});
  final String number;
  @override
  bool get stringify => false;
  @override
  List<Object?> get props => [number];
}

class SessionAddress extends Equatable {
  const SessionAddress({
    required this.detail,
    required this.postalCode,
    this.phoneNumber = '',
    this.city,
    this.province,
  });
  final String detail, postalCode, phoneNumber;
  final String? city, province;
  @override
  bool get stringify => false;
  @override
  List<Object?> get props => [detail, postalCode, phoneNumber, city, province];
}

/// One memory-only owner for customer data belonging to the active login token.
class CustomerSessionStore {
  SessionCustomer? _customer;
  CustomerSessionData? _data;

  SessionCustomer? get customer => _customer;
  CustomerSessionData? get data => _data;

  void replace(SessionCustomer customer, {CustomerSessionData? data}) {
    _customer = customer;
    _data = data;
  }

  void clear() {
    _customer = null;
    _data = null;
  }
}

CustomerSessionStore createCustomerSessionStore() => CustomerSessionStore();
