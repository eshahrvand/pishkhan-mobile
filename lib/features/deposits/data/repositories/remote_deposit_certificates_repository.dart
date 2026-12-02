import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:pishkhan_mobile/core/network/data/network_failure_mapper.dart';
import 'package:pishkhan_mobile/core/result/failure.dart';
import 'package:pishkhan_mobile/core/result/result.dart';
import 'package:pishkhan_mobile/core/security/access_token_store.dart';

import '../../domain/entities/certificate_data.dart';
import '../../domain/entities/invoice_identity.dart';
import '../../domain/entities/listed_deposit.dart';
import '../../domain/repositories/deposit_certificates_repository.dart';
import '../datasources/invoice_remote_data_source.dart';
import '../mappers/invoice_request_mapper.dart';
import '../mappers/invoice_response_mapper.dart';
import '../models/invoice_dto.dart';

// Owner-approved temporary codes (2026-12-02), pending the bank's city/province
// catalog. Real supplied location metadata takes precedence over this fallback.
const _temporaryInvoiceLocation = InvoiceAddressLocation(
  province: '1',
  city: '1',
);

class RemoteDepositCertificatesRepository
    implements DepositCertificatesRepository {
  const RemoteDepositCertificatesRepository(
    this.remote,
    this.tokens,
    this.catalog,
  );

  final InvoiceRemoteDataSource remote;
  final AccessTokenStore tokens;
  // Only tariffs/wallet and optional invoice metadata are local; the active
  // login session owns the account/address lists.
  final CertificateCatalog catalog;

  @override
  Future<Result<CertificateCatalog>> load() async {
    final customer = tokens.customerSessionStore.customer;
    final initialData =
        customer != null &&
            catalog.invoiceData?.applicant.nationalCode == customer.nationalCode
        ? catalog.invoiceData
        : null;
    return Success(
      CertificateCatalog(
        deposits: [
          for (final deposit in customer?.deposits ?? const [])
            ListedDeposit(id: deposit.number, number: deposit.number),
        ],
        addresses: [
          for (final (index, address)
              in (customer?.addresses ?? const []).indexed)
            CertificateAddress(
              id: 'session-address-$index',
              title: address.detail,
              detail: address.detail,
              postalCode: address.postalCode,
              phoneNumber: address.phoneNumber,
            ),
        ],
        printFeeRial: catalog.printFeeRial,
        deliveryFeeRial: catalog.deliveryFeeRial,
        walletBalanceRial: catalog.walletBalanceRial,
        embassies: catalog.embassies,
        currencies: catalog.currencies,
        invoiceData: customer == null
            ? null
            : InvoiceInitialData(
                applicant: InvoiceApplicant(
                  firstName: customer.firstName,
                  lastName: customer.lastName,
                  nationalCode: customer.nationalCode,
                  mobile: customer.mobile,
                ),
                englishIdentity: initialData?.englishIdentity,
                fallbackAddressLocation:
                    initialData?.fallbackAddressLocation ??
                    _temporaryInvoiceLocation,
                addressLocations: {
                  for (final (index, _) in customer.addresses.indexed)
                    'session-address-$index': _temporaryInvoiceLocation,
                  ...?initialData?.addressLocations,
                },
              ),
      ),
    );
  }

  @override
  Future<Result<CertificateReceipt>> submitAverageBalance(
    AverageBalanceRequest request,
  ) async {
    final token = tokens.accessToken;
    if (token == null || token.trim().isEmpty) {
      return const Err(DataFailure('invoice.authentication_required'));
    }
    final customer = tokens.customerSessionStore.customer;
    // These are missing initial-service values, not repeated form validation.
    // Geography currently uses the owner's temporary fallback above; English
    // identity still requires real supplied data.
    if (customer == null ||
        request.applicant == null ||
        request.applicant!.nationalCode != customer.nationalCode ||
        request.province == null ||
        request.city == null ||
        (request.language == CertificateLanguage.english &&
            request.englishIdentity == null)) {
      return const Err(DataFailure('invoice.data_unavailable'));
    }
    try {
      final raw = await remote.submitInvoice(mapInvoiceRequest(request), token);
      final decoded = jsonDecode(raw);
      if (decoded is! Map<String, dynamic>) {
        return const Err(DataFailure('invoice.invalid_response'));
      }
      return mapInvoiceReceipt(InvoiceResponseDto.fromJson(decoded));
    } on FormatException {
      return const Err(DataFailure('invoice.invalid_response'));
    } on TypeError {
      return const Err(DataFailure('invoice.invalid_response'));
    } on DioException catch (error) {
      if (error.error is FormatException || error.error is TypeError) {
        return const Err(DataFailure('invoice.invalid_response'));
      }
      return Err(mapNetworkFailure(error));
    } catch (error) {
      return Err(mapNetworkFailure(error));
    }
  }
}
