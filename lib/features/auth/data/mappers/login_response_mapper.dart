import 'package:pishkhan_mobile/core/result/failure.dart';
import 'package:pishkhan_mobile/core/result/result.dart';
import 'package:pishkhan_mobile/core/security/customer_session_store.dart';

import '../../domain/entities/login_identity.dart';
import '../models/auth_requests.dart';

Result<LoginOtpChallenge> mapOtpChallenge(
  AuthResponseDto response,
  LoginIdentity identity,
) {
  if (response.status != 0) {
    return Err(
      DataFailure(switch (response.message) {
        'WRONG_CAPTCHA' => 'auth.wrong_captcha',
        _ => 'auth.request_rejected',
      }),
    );
  }
  final token = response.token;
  if (token == null || token.trim().isEmpty) {
    return const Err(DataFailure('auth.invalid_response'));
  }
  return Success(LoginOtpChallenge(token: token, identity: identity));
}

Result<AuthenticatedCustomer> mapAuthenticatedCustomer(
  AuthResponseDto response,
  LoginOtpChallenge challenge,
) {
  if (response.status != 0) {
    return const Err(DataFailure('auth.otp_rejected'));
  }
  final customer = response.customer;
  if (response.token == null ||
      response.token!.trim().isEmpty ||
      customer == null ||
      customer.customerCode.trim().isEmpty ||
      customer.nationalCode != challenge.identity.nationalCode) {
    return const Err(DataFailure('auth.invalid_response'));
  }
  return Success(
    AuthenticatedCustomer(
      customerCode: customer.customerCode,
      nationalCode: customer.nationalCode,
      firstName: customer.firstName,
      lastName: customer.lastName,
    ),
  );
}

/// Maps only primary deposits and the customer's own initial addresses.
/// Related accounts/cards are separate contracts and are not merged here.
SessionCustomer mapLoginSessionCustomer(
  AuthResponseDto response,
  LoginOtpChallenge challenge,
  AuthenticatedCustomer customer,
) {
  final bankCustomer = response.customer!;
  final numbers = response.deposits
      .map((deposit) => deposit.depositNumber.trim())
      .toList();
  if (numbers.any((number) => number.isEmpty) ||
      numbers.toSet().length != numbers.length) {
    throw const FormatException('Invalid login deposit list');
  }
  return SessionCustomer(
    firstName: customer.firstName,
    lastName: customer.lastName,
    nationalCode: customer.nationalCode,
    mobile:
        [
              bankCustomer.mobile,
              bankCustomer.cellPhoneNo,
              challenge.identity.mobile,
            ]
            .whereType<String>()
            .map((value) => value.trim())
            .firstWhere((value) => value.isNotEmpty),
    deposits: [for (final number in numbers) SessionDeposit(number: number)],
    addresses: [
      for (final address in bankCustomer.addresses)
        if (address.address?.trim().isNotEmpty == true)
          SessionAddress(
            detail: address.address!,
            postalCode: address.postalCode ?? '',
            phoneNumber: address.cellPhoneNo ?? '',
            city: address.city ?? bankCustomer.shahr,
            province: address.province ?? bankCustomer.ostan,
          ),
      if (bankCustomer.addresses.isEmpty &&
          bankCustomer.address?.trim().isNotEmpty == true)
        SessionAddress(
          detail: bankCustomer.address!,
          postalCode: bankCustomer.postalCode ?? '',
          city: bankCustomer.shahr,
          province: bankCustomer.ostan,
          phoneNumber:
              bankCustomer.mobile ??
              bankCustomer.cellPhoneNo ??
              challenge.identity.mobile,
        ),
    ],
  );
}

/// Maps the complete validated `check-sms` response payload for persistence in
/// `SharedPreferences`, excluding the authentication token.
CustomerSessionData mapLoginSessionData(AuthResponseDto response) {
  final bankCustomer = response.customer!;
  return CustomerSessionData(
    customer: SessionCustomerProfile(
      customerCode: bankCustomer.customerCode,
      firstName: bankCustomer.firstName,
      lastName: bankCustomer.lastName,
      nationalCode: bankCustomer.nationalCode,
      fatherName: bankCustomer.fatherName,
      birthday: bankCustomer.birthday,
      customerType: bankCustomer.customerType,
      gender: bankCustomer.gender,
      idNumber: bankCustomer.idNumber,
      idSerial: bankCustomer.idSerial,
      locIssue: bankCustomer.locIssue,
      locBirth: bankCustomer.locBirth,
      nationality: bankCustomer.nationality,
      ostan: bankCustomer.ostan,
      shahr: bankCustomer.shahr,
      emergencyPhone: bankCustomer.emergencyPhone,
      mobile: bankCustomer.mobile,
      telephone: bankCustomer.telephone,
      postalCode: bankCustomer.postalCode,
      address: bankCustomer.address,
      email: bankCustomer.email,
      shahabCode: bankCustomer.shahabCode,
      cheque: bankCustomer.cheque,
      ibank: bankCustomer.ibank,
      mbank: bankCustomer.mbank,
      tbank: bankCustomer.tbank,
      cusJob: bankCustomer.cusJob,
      cusJobComment: bankCustomer.cusJobComment,
      isAlive: bankCustomer.isAlive,
      shahkarStatus: bankCustomer.shahkarStatus,
      cellPhoneNo: bankCustomer.cellPhoneNo,
      addresses: [
        for (final address in bankCustomer.addresses) _mapAddress(address),
      ],
    ),
    deposits: [
      for (final deposit in response.deposits)
        SessionDepositDetails(
          depositNumber: deposit.depositNumber.trim(),
          depositeState: deposit.depositeState,
          depType: deposit.depType,
          openingDate: deposit.openingDate,
          iban: deposit.iban,
          branchCode: deposit.branchCode,
          branchName: deposit.branchName,
          shahr: deposit.shahr,
          ostan: deposit.ostan,
          codeDesk: deposit.codeDesk,
          nameDesk: deposit.nameDesk,
          codeTrend: deposit.codeTrend,
          nameTrend: deposit.nameTrend,
          codeKanoon: deposit.codeKanoon,
          nameKanoon: deposit.nameKanoon,
          isCommercial: deposit.isCommercial,
          customers: [
            for (final member in deposit.customers) _mapDepositCustomer(member),
          ],
        ),
    ],
    depositsRelated: [
      for (final deposit in response.depositsRelated)
        SessionRelatedDeposit(
          id: deposit.id,
          nationalCode: deposit.nationalCode,
          depositNumber: deposit.depositNumber,
          depositeState: deposit.depositeState,
          depType: deposit.depType,
          openingDate: deposit.openingDate,
          processType: deposit.processType,
          nationalId: deposit.nationalId,
          isCommercial: deposit.isCommercial,
          customers: [
            for (final member in deposit.customers) _mapDepositCustomer(member),
          ],
        ),
    ],
    debitCards: [
      for (final card in response.debitCards)
        SessionDebitCard(
          cardNumber: card.cardNumber,
          ownerCardName: card.ownerCardName,
          ownerCardLastname: card.ownerCardLastname,
          ownerCardDeposnum: card.ownerCardDeposnum,
          ownerCardDeposName: card.ownerCardDeposName,
          ownerCardDeposLastname: card.ownerCardDeposLastname,
          ownerCardCustomerCode: card.ownerCardCustomerCode,
          cardStatusId: card.cardStatusId,
        ),
    ],
    relatedDebitCards: response.relatedDebitCards,
    modernUsers: [
      for (final user in response.modernUsers)
        SessionModernUser(
          nationalCode: user.nationalCode,
          customerCode: user.customerCode,
          subsystemTypeName: user.subsystemTypeName,
          lastTran: user.lastTran,
          userName: user.userName,
          authenticationTypeName: user.authenticationTypeName,
        ),
    ],
    relatedModernUsers: response.relatedModernUsers,
    loans: response.loans,
    relatedAddresses: response.relatedAddresses == null
        ? null
        : [for (final address in response.relatedAddresses!) _mapAddress(address)],
    relatedPhoneNumbers: response.relatedPhoneNumbers,
    lastRequestTimestamp: response.lastRequestTimestamp,
    extendCount: response.extendCount,
    apid: response.apid,
  );
}

SessionCustomerAddress _mapAddress(AuthAddressDto address) =>
    SessionCustomerAddress(
      address: address.address,
      customerCode: address.customerCode,
      city: address.city,
      province: address.province,
      postalCode: address.postalCode,
      cellPhoneNo: address.cellPhoneNo,
      postalCodeValidationState: address.postalCodeValidationState,
    );

SessionDepositCustomer _mapDepositCustomer(AuthDepositCustomerDto member) =>
    SessionDepositCustomer(
      cusDepId: member.cusDepId,
      customerCode: member.customerCode,
      relationType: member.relationType,
      percentageShare: member.percentageShare,
      depositNumber: member.depositNumber,
      nationalCode: member.nationalCode,
      firstName: member.firstName,
      lastName: member.lastName,
    );
