import 'package:pishkhan_mobile/core/security/customer_session_store.dart';

import 'dart:ui';

import 'package:pishkhan_mobile/core/di/injection_container.dart';
import 'package:pishkhan_mobile/core/enums/request_status.dart';
import 'package:pishkhan_mobile/features/deposits/domain/repositories/deposit_certificates_repository.dart';
import 'package:pishkhan_mobile/features/deposits/presentation/average_balance/cubit/average_balance_cubit.dart';
import 'package:pishkhan_mobile/generated/l10n.dart';

import 'average_balance_cubit_test.dart'
    show completeInvoiceInputs, invoiceTestCatalog;

import 'dart:convert';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pishkhan_mobile/core/network/data/dio_factory.dart';
import 'package:pishkhan_mobile/core/result/result.dart';
import 'package:pishkhan_mobile/core/security/access_token_store.dart';
import 'package:pishkhan_mobile/core/validators/jalali_date_parser.dart';
import 'package:pishkhan_mobile/features/deposits/data/datasources/invoice_remote_data_source.dart';
import 'package:pishkhan_mobile/features/deposits/data/repositories/remote_deposit_certificates_repository.dart';
import 'package:pishkhan_mobile/features/deposits/domain/entities/certificate_data.dart';
import 'package:pishkhan_mobile/features/deposits/domain/entities/invoice_identity.dart';
import 'package:pishkhan_mobile/features/deposits/domain/usecases/average_balance_usecase.dart';

// In-memory transport: no request in this file can reach the bank.
class InvoiceBankAdapter implements HttpClientAdapter {
  final requests = <RequestOptions>[];
  Object? body = {
    'status': 0,
    'message': 'Done',
    'request': {'id': 42},
  };
  int status = 200;
  DioExceptionType? error;

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? stream,
    Future<void>? cancelFuture,
  ) async {
    requests.add(options);
    if (error != null) {
      throw DioException(requestOptions: options, type: error!);
    }
    return ResponseBody.fromString(
      body is String ? body as String : jsonEncode(body),
      status,
      headers: {
        Headers.contentTypeHeader: [
          body is String ? 'text/html' : 'application/json',
        ],
      },
    );
  }

  @override
  void close({bool force = false}) {}
}

AverageBalanceRequest invoiceRequest({
  CertificateLanguage language = CertificateLanguage.persian,
  StatementTurnover turnover = StatementTurnover.depositsAndWithdrawals,
  bool includeEnglish = true,
}) => AverageBalanceRequest(
  depositId: 'local-catalog-id',
  depositNumber: '10.7654321.1',
  applicant: InvoiceApplicant(
    firstName: 'کاربر',
    lastName: 'نمونه',
    nationalCode: '0081234562',
    mobile: '09120000000',
  ),
  province: '3',
  city: '18',
  language: language,
  turnover: turnover,
  address: const CertificateAddress(
    id: 'new-address',
    title: 'نشانی کاربر',
    detail: 'نشانی واردشده توسط کاربر',
    postalCode: '1234567890',
  ),
  fromDate: JalaliDateParser.parse('1405/09/01')!,
  toDate: JalaliDateParser.parse('1405/09/10')!,
  englishIdentity: language == CertificateLanguage.english && includeEnglish
      ? InvoiceEnglishIdentity(
          firstName: 'Sample',
          lastName: 'Customer',
          fatherName: 'Father',
          address: 'Tehran, Iran',
          passportNumber: 'A12345678',
          passportExpiry: DateTime.utc(2026, 12, 15),
        )
      : null,
  recipientName: 'گیرنده دوم',
  recipientNationalId: '0081234562',
  agentIdentifier: 'agent-ui-only',
  idempotencyKey: 'local-retry-key',
);

Matcher invoiceFailure(String code) => isA<Err<CertificateReceipt>>().having(
  (result) => result.failure.code,
  'failure code',
  code,
);

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  late Dio dio;
  late InvoiceBankAdapter adapter;
  late AccessTokenStore tokens;
  late RemoteDepositCertificatesRepository repository;
  late SubmitAverageBalanceUseCase submit;

  setUp(() async {
    adapter = InvoiceBankAdapter();
    dio = createBankDio()..httpClientAdapter = adapter;
    // This test concerns the wire contract, not the separately tested diagnostics.
    dio.interceptors.clear();
    tokens = AccessTokenStore();
    await tokens.replace('session-token');
    tokens.customerSessionStore.replace(
      SessionCustomer(
        firstName: 'کاربر',
        lastName: 'نمونه',
        nationalCode: '0081234562',
        mobile: '09120000000',
        deposits: const [SessionDeposit(number: '10.7654321.1')],
        addresses: const [
          SessionAddress(detail: 'نشانی کاربر', postalCode: '1234567890'),
        ],
      ),
    );
    repository = RemoteDepositCertificatesRepository(
      InvoiceRemoteDataSource(dio),
      tokens,
      CertificateCatalog(
        deposits: const [],
        addresses: const [],
        invoiceData: InvoiceInitialData(
          applicant: invoiceTestCatalog.invoiceData!.applicant,
          englishIdentity: invoiceTestCatalog.invoiceData!.englishIdentity,
          addressLocations: const {
            'home': InvoiceAddressLocation(province: '1', city: '1'),
            'session-address-0': InvoiceAddressLocation(
              province: '1',
              city: '1',
            ),
          },
        ),
      ),
    );
    submit = SubmitAverageBalanceUseCase(repository);
  });
  tearDown(() => dio.close(force: true));

  for (final entry in {
    StatementTurnover.depositsAndWithdrawals: 'BOTH',
    StatementTurnover.withdrawals: 'BED',
    StatementTurnover.deposits: 'BES',
    StatementTurnover.averageBalance: 'AVG',
  }.entries) {
    test('FA ${entry.value}: exact body, token and server receipt', () async {
      final result = await submit(invoiceRequest(turnover: entry.key));
      expect(
        result,
        isA<Success<CertificateReceipt>>().having(
          (result) => result.data,
          'receipt',
          const CertificateReceipt(reference: '42'),
        ),
      );
      final options = adapter.requests.single;
      expect(
        options.uri.toString(),
        'https://apii.rqbank.ir/v2/request/invoice',
      );
      expect(options.method, 'POST');
      expect(options.headers['token'], 'session-token');
      expect(options.headers['thirdparty'], 'PWA');
      expect(options.headers['Accept'], 'application/json, text/plain, */*');
      expect(options.contentType, 'application/json');
      expect(options.data, {
        'deposits': [
          {'depositNumber': '10.7654321.1'},
        ],
        'firstName': 'کاربر',
        'lastName': 'نمونه',
        'nationalCode': '0081234562',
        'mobile': '09120000000',
        'lang': 'FA',
        'turnOverType': entry.value,
        'receiveType': 'Post',
        'dateFrom': '1405/09/01',
        'dateTo': '1405/09/10',
        'province': '3',
        'city': '18',
        'postalCode': '1234567890',
        'address': 'نشانی واردشده توسط کاربر',
      });
      expect(options.headers.containsKey('Idempotency-Key'), isFalse);
    });
  }

  test(
    'EN average sends all six Latin fields and Gregorian passport expiry',
    () async {
      await submit(
        invoiceRequest(
          language: CertificateLanguage.english,
          turnover: StatementTurnover.averageBalance,
        ),
      );
      final body = adapter.requests.single.data as Map<String, dynamic>;
      expect(body, containsPair('lang', 'EN'));
      expect(body, containsPair('turnOverType', 'AVG'));
      expect(body, containsPair('latinFirstName', 'Sample'));
      expect(body, containsPair('latinLastName', 'Customer'));
      expect(body, containsPair('latinFatherName', 'Father'));
      expect(body, containsPair('latinAddress', 'Tehran, Iran'));
      expect(body, containsPair('passportNo', 'A12345678'));
      expect(body, containsPair('passportExp', '2026/12/15'));
      expect(body, containsPair('address', 'نشانی واردشده توسط کاربر'));
    },
  );

  test('HTTP 200 with an open request is a business failure', () async {
    adapter.body = {
      'status': -1,
      'message': 'THERE_IS_ANOTHER_OPEN_REQUEST',
      'request': null,
    };
    expect(
      await submit(invoiceRequest()),
      invoiceFailure('invoice.open_request'),
    );
  });

  for (final body in <Object?>[
    {},
    null,
    [],
    {'status': 0, 'request': null},
    {
      'status': 0,
      'request': {'id': 0},
    },
    {
      'status': 0,
      'request': {'id': '42'},
    },
    {
      'status': 0.5,
      'request': {'id': 42},
    },
  ]) {
    test('malformed success $body never produces a receipt', () async {
      adapter.body = body;
      expect(
        await submit(invoiceRequest()),
        invoiceFailure('invoice.invalid_response'),
      );
      expect(adapter.requests, hasLength(1));
    });
  }

  test(
    'unrecognized business errors are rejected without leaking bank text',
    () async {
      adapter.body = {
        'status': -1,
        'message': 'INTERNAL_DETAIL',
        'request': {'id': 42},
      };
      expect(
        await submit(invoiceRequest()),
        invoiceFailure('invoice.rejected'),
      );
    },
  );

  test(
    'missing initial English data cannot cause a partial bank POST',
    () async {
      expect(
        await submit(
          invoiceRequest(
            language: CertificateLanguage.english,
            includeEnglish: false,
          ),
        ),
        invoiceFailure('invoice.data_unavailable'),
      );
      expect(adapter.requests, isEmpty);
    },
  );

  test(
    'token is read for each request; cleared session cannot submit',
    () async {
      await submit(invoiceRequest());
      await tokens.replace('new-token');
      tokens.customerSessionStore.replace(
        SessionCustomer(
          firstName: 'کاربر',
          lastName: 'نمونه',
          nationalCode: '0081234562',
          mobile: '09120000000',
        ),
      );
      await submit(invoiceRequest());
      expect(adapter.requests.last.headers['token'], 'new-token');
      await tokens.clear();
      expect(
        await submit(invoiceRequest()),
        invoiceFailure('invoice.authentication_required'),
      );
      expect(adapter.requests, hasLength(2));
    },
  );

  test(
    'HTTP failure and timeout are mapped without automatic POST replay',
    () async {
      adapter.status = 401;
      expect(await submit(invoiceRequest()), invoiceFailure('http.401'));
      expect(adapter.requests, hasLength(1));
      adapter.error = DioExceptionType.receiveTimeout;
      expect(
        await submit(invoiceRequest()),
        invoiceFailure('network.receive_timeout'),
      );
      expect(adapter.requests, hasLength(2));
    },
  );

  test('Cubit retries business failures and then publishes the real server receipt', () async {
    configureDependencies();
    addTearDown(() => getIt.reset());
    await S.load(const Locale('fa'));
    await getIt.unregister<DepositCertificatesRepository>();
    getIt.registerSingleton<DepositCertificatesRepository>(repository);
    final cubit = AverageBalanceCubit();
    addTearDown(cubit.close);
    await cubit.fetchCatalog();
    cubit.selectDeposit(cubit.state.catalog!.deposits.first);
    completeInvoiceInputs(cubit);
    cubit.selectLanguage(CertificateLanguage.english);
    cubit.selectTurnover(StatementTurnover.averageBalance);
    await cubit.continueFlow();
    cubit.selectAddress(cubit.state.addresses.first);
    await cubit.continueFlow();
    final statuses = <RequestStatus>[];
    final subscription = cubit.stream.listen(
      (state) => statuses.add(state.submissionStatus),
    );
    addTearDown(subscription.cancel);
    adapter.body = {
      'status': -1,
      'message': 'THERE_IS_ANOTHER_OPEN_REQUEST',
      'request': null,
    };
    await cubit.continueFlow();
    expect(cubit.state.submissionStatus, RequestStatus.failure);
    expect(cubit.state.message, S.current.invoiceOpenRequest);
    expect(cubit.state.receipt, isNull);
    await cubit.continueFlow();
    expect(cubit.state.submissionStatus, RequestStatus.failure);
    adapter.body = {
      'status': 0,
      'message': 'Done',
      'request': {'id': 99},
    };
    await cubit.continueFlow();
    expect(cubit.state.receipt, const CertificateReceipt(reference: '99'));
    expect(cubit.state.receipt!.isMock, isFalse);
    expect(cubit.state.canContinue, isFalse);
    expect(cubit.state.message, S.current.invoiceOpenRequest);
    expect(
      statuses.where((status) => status == RequestStatus.failure),
      hasLength(2),
    );
    expect(adapter.requests, hasLength(3));
  });

  test('catalog prefills the authenticated applicant without editable identity fields', () async {
    final loaded =
        (await repository.load() as Success<CertificateCatalog>).data;
    expect(loaded.invoiceData!.applicant.firstName, 'کاربر');
    expect(loaded.invoiceData!.applicant.mobile, '09120000000');
    expect(loaded.invoiceData!.addressLocations['home']!.city, '1');
    tokens.customerSessionStore.replace(
      SessionCustomer(
        firstName: 'Other',
        lastName: 'Customer',
        nationalCode: '0044556677',
        mobile: '09120000001',
      ),
    );
    final other = (await repository.load() as Success<CertificateCatalog>).data;
    expect(other.invoiceData!.applicant.firstName, 'Other');
    expect(other.invoiceData!.englishIdentity, isNull);
    expect(other.invoiceData!.addressLocations, isEmpty);
    expect(
      await submit(invoiceRequest()),
      invoiceFailure('invoice.data_unavailable'),
    );
    expect(adapter.requests, isEmpty);
  });

  test(
    'a restored token without initial profile cannot send an invoice',
    () async {
      tokens.customerSessionStore.clear();
      expect(
        await submit(invoiceRequest()),
        invoiceFailure('invoice.data_unavailable'),
      );
      expect(adapter.requests, isEmpty);
    },
  );

  test(
    'non-JSON response becomes invoice.invalid_response without crash',
    () async {
      adapter.body = '<html>Bad Gateway</html>';
      expect(
        await submit(invoiceRequest()),
        invoiceFailure('invoice.invalid_response'),
      );
      expect(adapter.requests, hasLength(1));
    },
  );

  test('catalog stays local and does not require a bank session', () async {
    await tokens.clear();
    expect(
      await repository.load(),
      isA<Success<CertificateCatalog>>().having(
        (result) => result.data,
        'catalog',
        CertificateCatalog(deposits: const [], addresses: const []),
      ),
    );
    expect(adapter.requests, isEmpty);
  });

  test(
    'supplied geography overrides the approved temporary fallback',
    () async {
      final withLocations = RemoteDepositCertificatesRepository(
        InvoiceRemoteDataSource(dio),
        tokens,
        CertificateCatalog(
          deposits: const [],
          addresses: const [],
          invoiceData: InvoiceInitialData(
            applicant: invoiceTestCatalog.invoiceData!.applicant,
            addressLocations: const {
              'session-address-0': InvoiceAddressLocation(
                province: '3',
                city: '18',
              ),
            },
          ),
        ),
      );
      final result = await withLocations.load() as Success<CertificateCatalog>;
      expect(
        result.data.invoiceData!.addressLocations['session-address-0'],
        const InvoiceAddressLocation(province: '3', city: '18'),
      );
      expect(
        result.data.invoiceData!.fallbackAddressLocation,
        const InvoiceAddressLocation(province: '1', city: '1'),
      );
      expect(adapter.requests, isEmpty);
    },
  );
}
