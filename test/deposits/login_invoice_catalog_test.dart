import 'dart:convert';
import 'dart:typed_data';

import 'package:avp_ui/avp_ui.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pishkhan_mobile/core/di/injection_container.dart';
import 'package:pishkhan_mobile/core/result/result.dart';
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

import '../support/auth_test_dependencies.dart';
import 'certificate_test_support.dart';

// Synthetic values following the supplied check-sms schema. Never reaches a bank.
class LoginInvoiceAdapter implements HttpClientAdapter {
  final requests = <RequestOptions>[];
  List<Object?> deposits = [
    {'depositNumber': '10.7000000.1', 'depositeState': 'باز', 'depType': '11'},
  ];

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? stream,
    Future<void>? cancelFuture,
  ) async {
    requests.add(options);
    return ResponseBody.fromString(
      jsonEncode({
        'status': 0,
        'message': 'OK',
        'token': 'synthetic-final-token',
        'customer': {
          'customerCode': '7000000',
          'nationalCode': testLoginIdentity.nationalCode,
          'firstName': 'Sample',
          'lastName': 'Customer',
          'mobile': '09120000001',
          'addresses': [
            {
              'address': 'نشانی اولیه کاربر',
              'postalCode': '1234567890',
              'cellPhoneNo': '09120000001',
              'province': 'استان نمونه',
              'city': 'شهر نمونه',
            },
          ],
        },
        'deposits': deposits,
        'depositsRelated': [
          {'depositNumber': '10.9999999.1'},
        ],
        'debitCards': [],
        'loans': [],
      }),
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
    await tester.runAsync(login);
    await getIt<AccessTokenStore>().clear();
    final empty =
        await getIt<DepositCertificatesRepository>().load()
            as Success<CertificateCatalog>;
    expect(empty.data.deposits, isEmpty);
    expect(empty.data.addresses, isEmpty);
    adapter.deposits = [
      {'depositNumber': '10.7000000.2'},
    ];
    await tester.runAsync(login);
    final next =
        await getIt<DepositCertificatesRepository>().load()
            as Success<CertificateCatalog>;
    expect(next.data.deposits.single.number, '10.7000000.2');
  });

  test('malformed account data cannot replace a validated session', () async {
    await tester.runAsync(login);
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
}
