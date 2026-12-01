import 'package:pishkhan_mobile/core/result/failure.dart';
import 'package:pishkhan_mobile/core/result/result.dart';

import '../../domain/entities/login_identity.dart';
import '../models/auth_requests.dart';

import 'package:pishkhan_mobile/core/security/customer_session_store.dart';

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
            city: address.city,
            province: address.province,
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
