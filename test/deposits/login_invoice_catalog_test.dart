import 'dart:convert';

import 'package:avp_ui/avp_ui.dart';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:pishkhan_mobile/core/di/injection_container.dart';
import 'package:pishkhan_mobile/core/enums/request_status.dart';
import 'package:pishkhan_mobile/core/result/result.dart';
import 'package:pishkhan_mobile/core/router/router_session.dart';
import 'package:pishkhan_mobile/core/security/access_token_store.dart';
import 'package:pishkhan_mobile/core/security/customer_session_store.dart';
import 'package:pishkhan_mobile/features/auth/domain/entities/login_identity.dart';
import 'package:pishkhan_mobile/features/auth/domain/usecases/login_usecase.dart';
import 'package:pishkhan_mobile/features/deposits/domain/entities/certificate_data.dart';
import 'package:pishkhan_mobile/features/deposits/domain/entities/listed_deposit.dart';
import 'package:pishkhan_mobile/features/deposits/domain/repositories/deposit_certificates_repository.dart';
import 'package:pishkhan_mobile/features/deposits/presentation/average_balance/cubit/average_balance_cubit.dart';
import 'package:pishkhan_mobile/features/deposits/presentation/average_balance/screens/average_balance_screen.dart';
import 'package:pishkhan_mobile/generated/l10n.dart';
import 'package:pishkhan_mobile/shared/widgets/app_service_result_sheet.dart';

import '../support/auth_test_dependencies.dart';
import '../support/secure_storage_test_driver.dart';
import 'certificate_test_support.dart';

// Synthetic values following the supplied check-sms schema. Never reaches a bank.
class LoginInvoiceAdapter implements HttpClientAdapter {
  final requests = <RequestOptions>[];
  List<Object?> deposits = [
    {
      'depositNumber': '10.7000000.1',
      'depositeState': 'باز',
      'depType': '11',
      'openingDate': '14040116',
      'iban': 'IR710700010001113041147001',
      'branchCode': '10',
      'branchName': 'بانکداري اجتماعي متمرکز (بام)',
      'shahr': null,
      'ostan': 'تهران',
      'codeDesk': '0100001',
      'nameDesk': 'تهران',
      'codeTrend': '10998',
      'nameTrend': 'هادی فرداپ',
      'codeKanoon': '100008',
      'nameKanoon': 'کانون هادی افتتاح سپرده استان تهران',
      'isCommercial': null,
      'customers': [
        {
          'cusDepId': 281548589538,
          'customerCode': 7000000,
          'relationType': 'صاحب سپرده و امضاء',
          'percentageShare': 100.0,
          'depositNumber': '10.7000000.1',
          'nationalCode': testLoginIdentity.nationalCode,
          'firstName': 'Sample',
          'lastName': 'Customer',
        },
      ],
    },
  ];
  Object? checkSmsOverride;
  Object? invoiceResponse;

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? stream,
    Future<void>? cancelFuture,
  ) async {
    requests.add(options);
    if (options.path == '/v2/request/invoice') {
      return ResponseBody.fromString(
        jsonEncode(
          invoiceResponse ??
              {
                'status': 0,
                'message': 'OK',
                'request': {'id': 77},
              },
        ),
        200,
        headers: {
          Headers.contentTypeHeader: ['application/json'],
        },
      );
    }
    return ResponseBody.fromString(
      jsonEncode(
        checkSmsOverride ??
            {
              'status': 0,
              'message': 'OK',
              'token': 'synthetic-final-token',
              'lastRequestTimestamp': 1796123872557,
              'extendCount': 0,
              'apid': 2,
              'customer': {
                'customerCode': '7000000',
                'nationalCode': testLoginIdentity.nationalCode,
                'firstName': 'Sample',
                'lastName': 'Customer',
                'fatherName': 'Father',
                'birthday': '1380/11/01',
                'customerType': 'حقیقی',
                'gender': 'مرد',
                'idNumber': '0',
                'idSerial': 'د28591825',
                'locIssue': 'ری',
                'locBirth': 'ری',
                'nationality': 'ايران',
                'ostan': 'تهران',
                'shahr': 'بهارستان',
                'emergencyPhone': '09120000001',
                'mobile': '09120000001',
                'telephone': '09120000001',
                'postalCode': '1234567890',
                'address': 'نشانی اولیه کاربر',
                'email': null,
                'shahabCode': '1000000481129643',
                'cheque': '0',
                'ibank': '0',
                'mbank': '1',
                'tbank': '0',
                'cusJob': 'محصل',
                'cusJobComment': 'مهندسی کامپیوتر',
                'isAlive': '1',
                'shahkarStatus': 'مطابق',
                'cellPhoneNo': '09120000001',
                'addresses': [
                  {
                    'address': 'نشانی اولیه کاربر',
                    'customerCode': '7000000',
                    'postalCode': '1234567890',
                    'cellPhoneNo': '09120000001',
                    'province': 'استان نمونه',
                    'city': 'شهر نمونه',
                    'postalCodeValidationState': 1,
                  },
                ],
              },
              'deposits': deposits,
              'depositsRelated': [
                {
                  'id': '10.9999999.1ALL',
                  'nationalCode': testLoginIdentity.nationalCode,
                  'depositNumber': '10.9999999.1',
                  'depositeState': 'باز',
                  'depType': '11',
                  'openingDate': '14040116',
                  'processType': 'ALL',
                  'nationalId': testLoginIdentity.nationalCode,
                  'isCommercial': null,
                },
              ],
              'debitCards': [
                {
                  'cardNumber': '5041721236882537',
                  'ownerCardName': 'Sample',
                  'ownerCardLastname': 'Customer',
                  'ownerCardDeposnum': '10.7000000.1',
                  'ownerCardCustomerCode': '7000000',
                  'cardStatusId': '1',
                },
              ],
              'relatedDebitCards': null,
              'modernUsers': [
                {
                  'nationalCode': testLoginIdentity.nationalCode,
                  'customerCode': '7000000',
                  'subsystemTypeName': 'موبایل بانک',
                  'lastTran': '14050908',
                  'userName': '7000000',
                  'authenticationTypeName': 'رمز ثابت',
                },
              ],
              'relatedModernUsers': null,
              'loans': [],
              'relatedAddresses': null,
              'relatedPhoneNumbers': null,
            },
      ),
      200,
      headers: {
        Headers.contentTypeHeader: ['application/json'],
      },
    );
  }

  @override
  void close({bool force = false}) {}
}

void main() {
  setUpAll(loadCertificateFonts);
  late LoginInvoiceAdapter adapter;
  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    configureDependencies();
    // Only storage/transport are controlled. Auth, invoice repositories and
    // UseCases use production DI, so a mocked invoice catalog cannot hide drift.
    await getIt.unregister<AccessTokenStore>();
    getIt.registerSingleton(
      AccessTokenStore(customerSessionStore: getIt<CustomerSessionStore>()),
    );
    adapter = LoginInvoiceAdapter();
    getIt<Dio>().interceptors.clear();
    getIt<Dio>().httpClientAdapter = adapter;
  });
  tearDown(() => getIt.reset());

  Future<void> login() async {
    final result = await getIt<VerifyLoginOtpUseCase>()(
      testOtpChallenge,
      '123456',
    );
    expect(result, isA<Success<AuthenticatedCustomer>>());
  }

  testWidgets(
    'check-sms deposits and addresses populate the unchanged selectors',
    (tester) async {
      await tester.runAsync(login);
      final session = getIt<CustomerSessionStore>().customer!;
      expect(session.deposits.single.number, '10.7000000.1');
      expect(session.mobile, '09120000001');
      expect(() => session.deposits.clear(), throwsUnsupportedError);
      expect(() => session.addresses.clear(), throwsUnsupportedError);
      await mountCertificate(tester, const AverageBalanceScreen());
      expect(find.text(S.current.depositsEmpty), findsNothing);
      await tester.tap(find.byType(AppSelect<ListedDeposit>));
      await tester.pumpAndSettle();
      expect(find.byType(AppSelectSheet<ListedDeposit>), findsOneWidget);
      expect(find.text('10.7000000.1'), findsOneWidget);
      expect(find.text('10.9999999.1'), findsNothing);
      await tester.tap(find.text('10.7000000.1'));
      await tester.pumpAndSettle();
      final cubit = tester
          .element(find.byType(AppStepper))
          .read<AverageBalanceCubit>();
      expect(cubit.state.deposit!.number, '10.7000000.1');
      expect(cubit.state.catalog!.invoiceData!.applicant.firstName, 'Sample');
      cubit.selectLanguage(CertificateLanguage.persian);
      cubit.selectTurnover(StatementTurnover.averageBalance);
      cubit.applyDateRangeSelection(
        DateTimeRange(
          start: DateTime.utc(2026, 11, 22),
          end: DateTime.utc(2026, 12, 1),
        ),
      );
      await cubit.continueFlow();
      await tester.pumpAndSettle();
      expect(cubit.state.addresses.single.detail, 'نشانی اولیه کاربر');
      expect(find.text(S.current.issuanceAddAddress), findsOneWidget);
      await tester.tap(find.byType(AppSelect<CertificateAddress>));
      await tester.pumpAndSettle();
      expect(find.text('نشانی اولیه کاربر'), findsOneWidget);
      await tester.tap(find.text('نشانی اولیه کاربر'));
      await tester.pumpAndSettle();
      expect(cubit.state.address!.postalCode, '1234567890');
      expect(adapter.requests.single.path, '/check-sms');
      expect(tester.takeException(), isNull);
    },
  );

  testWidgets('empty login list opens the same sheet with the empty message', (
    tester,
  ) async {
    adapter.deposits = [];
    await tester.runAsync(login);
    await mountCertificate(tester, const AverageBalanceScreen());
    expect(find.byType(AppSelect<ListedDeposit>), findsOneWidget);
    expect(find.text(S.current.depositsEmpty), findsNothing);
    await tester.tap(find.byType(AppSelect<ListedDeposit>));
    await tester.pumpAndSettle();
    expect(find.byType(AppSelectSheet<ListedDeposit>), findsOneWidget);
    expect(find.text(S.current.depositsEmpty), findsOneWidget);
    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
    expect(find.byType(AppSelect<ListedDeposit>), findsOneWidget);
    expect(find.text(S.current.depositsEmpty), findsNothing);
    expect(tester.takeException(), isNull);
  });

  test('logout and a new login never reuse earlier accounts', () async {
    await login();
    await getIt<AccessTokenStore>().clear();
    final empty =
        await getIt<DepositCertificatesRepository>().load()
            as Success<CertificateCatalog>;
    expect(empty.data.deposits, isEmpty);
    expect(empty.data.addresses, isEmpty);
    adapter.deposits = [
      {'depositNumber': '10.7000000.2'},
    ];
    await login();
    final next =
        await getIt<DepositCertificatesRepository>().load()
            as Success<CertificateCatalog>;
    expect(next.data.deposits.single.number, '10.7000000.2');
  });

  test('malformed account data cannot replace a validated session', () async {
    await login();
    final previous = getIt<CustomerSessionStore>().customer;
    adapter.deposits = [
      {'depositNumber': ''},
    ];
    expect(
      await getIt<VerifyLoginOtpUseCase>()(testOtpChallenge, '123456'),
      isA<Err<AuthenticatedCustomer>>(),
    );
    expect(getIt<CustomerSessionStore>().customer, same(previous));
  });

  testWidgets(
    'fresh login restores RAM-only account data and submits invoice after app restart',
    (tester) async {
      final device = SecureStorageTestDriver()..install();
      addTearDown(device.uninstall);
      debugDefaultTargetPlatformOverride = TargetPlatform.android;
      final RouterSession? restarted;
      try {
        await getIt.unregister<AccessTokenStore>();
        getIt.registerLazySingleton(
          () => createAccessTokenStore(
            customerSessionStore: getIt<CustomerSessionStore>(),
          ),
        );

        await tester.runAsync(login);
        final savedData = getIt<CustomerSessionStore>().data!;
        expect(savedData.customer.fatherName, 'Father');
        expect(savedData.customer.shahabCode, '1000000481129643');
        expect(savedData.deposits.single.iban, 'IR710700010001113041147001');
        expect(savedData.debitCards.single.cardNumber, '5041721236882537');
        expect(savedData.modernUsers.single.subsystemTypeName, 'موبایل بانک');
        expect(savedData.depositsRelated.single.depositNumber, '10.9999999.1');
        expect(savedData.apid, 2);

        expect((await SharedPreferences.getInstance()).getKeys(), isEmpty);
        // A cold app restart must not restore customer PII or authentication.
        await getIt.reset();
        configureDependencies();
        getIt<Dio>().interceptors.clear();
        getIt<Dio>().httpClientAdapter = adapter;
        restarted = await tester.runAsync(RouterSession.restore);
      } finally {
        debugDefaultTargetPlatformOverride = null;
      }
      addTearDown(restarted!.dispose);
      expect(restarted.isAuthenticated, isFalse);
      expect(getIt<CustomerSessionStore>().customer, isNull);
      expect(getIt<CustomerSessionStore>().data, isNull);
      await tester.runAsync(login);

      await mountCertificate(tester, const AverageBalanceScreen());
      final cubit = tester
          .element(find.byType(AppStepper))
          .read<AverageBalanceCubit>();
      expect(cubit.state.catalog!.deposits.single.number, '10.7000000.1');
      expect(cubit.state.addresses.single.detail, 'نشانی اولیه کاربر');
      expect(
        cubit
            .state
            .catalog!
            .invoiceData!
            .addressLocations['session-address-0']!
            .province,
        '1',
      );
      expect(
        cubit
            .state
            .catalog!
            .invoiceData!
            .addressLocations['session-address-0']!
            .city,
        '1',
      );

      cubit.selectDeposit(cubit.state.catalog!.deposits.single);
      cubit.selectLanguage(CertificateLanguage.persian);
      cubit.selectTurnover(StatementTurnover.depositsAndWithdrawals);
      cubit.applyDateRangeSelection(
        DateTimeRange(
          start: DateTime.utc(2026, 11, 22),
          end: DateTime.utc(2026, 12, 1),
        ),
      );
      await cubit.continueFlow();
      cubit.selectAddress(cubit.state.addresses.single);
      await cubit.continueFlow();
      await tester.runAsync(cubit.continueFlow);
      await tester.pumpAndSettle();

      expect(cubit.state.submissionStatus, RequestStatus.success);
      expect(cubit.state.receipt, const CertificateReceipt(reference: '77'));
      expect(find.byType(AppServiceResultSheet), findsOneWidget);
      expect(find.text(S.current.loanDeferralSuccess), findsOneWidget);
      expect(find.text(S.current.issuanceComplete), findsNothing);
      expect(find.text('77'), findsOneWidget);
      final invoiceCall = adapter.requests.last;
      expect(invoiceCall.path, '/v2/request/invoice');
      expect(invoiceCall.headers['thirdparty'], 'PWA');
      expect(
        invoiceCall.headers['Accept'],
        'application/json, text/plain, */*',
      );
      expect(invoiceCall.data['province'], '1');
      expect(invoiceCall.data['city'], '1');
      expect(invoiceCall.data['address'], 'نشانی اولیه کاربر');
      expect(invoiceCall.data['postalCode'], '1234567890');
    },
  );
}
