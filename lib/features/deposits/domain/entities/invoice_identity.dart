import 'package:equatable/equatable.dart';

/// Initial service data used by the invoice body, without adding UI controls.
class InvoiceInitialData extends Equatable {
  InvoiceInitialData({
    required this.applicant,
    this.englishIdentity,
    this.fallbackAddressLocation,
    Map<String, InvoiceAddressLocation> addressLocations = const {},
  }) : addressLocations = Map.unmodifiable(addressLocations);

  final InvoiceApplicant applicant;
  final InvoiceEnglishIdentity? englishIdentity;
  final InvoiceAddressLocation? fallbackAddressLocation;
  final Map<String, InvoiceAddressLocation> addressLocations;
  @override
  bool get stringify => false;
  @override
  List<Object?> get props => [
    applicant,
    englishIdentity,
    addressLocations,
    fallbackAddressLocation,
  ];
}

class InvoiceAddressLocation extends Equatable {
  const InvoiceAddressLocation({required this.province, required this.city});
  final String province, city;
  @override
  List<Object?> get props => [province, city];
}

class InvoiceApplicant extends Equatable {
  const InvoiceApplicant({
    required this.firstName,
    required this.lastName,
    required this.nationalCode,
    required this.mobile,
  });
  final String firstName, lastName, nationalCode, mobile;
  @override
  bool get stringify => false;
  @override
  List<Object?> get props => [firstName, lastName, nationalCode, mobile];
}

class InvoiceEnglishIdentity extends Equatable {
  const InvoiceEnglishIdentity({
    required this.firstName,
    required this.lastName,
    required this.fatherName,
    required this.address,
    required this.passportNumber,
    required this.passportExpiry,
  });
  final String firstName, lastName, fatherName, address, passportNumber;
  final DateTime passportExpiry;
  @override
  bool get stringify => false;
  @override
  List<Object?> get props => [
    firstName,
    lastName,
    fatherName,
    address,
    passportNumber,
    passportExpiry,
  ];
}
