import 'package:equatable/equatable.dart';

import 'customer_session_data.dart';

export 'customer_session_data.dart';

/// Validated login identity for the current process; never persisted with tokens.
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
