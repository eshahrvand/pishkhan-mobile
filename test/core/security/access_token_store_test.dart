import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pishkhan_mobile/core/security/access_token_store.dart';
import 'package:pishkhan_mobile/core/security/customer_session_store.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../support/secure_storage_test_driver.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  late SecureStorageTestDriver device;
  final customer = SessionCustomer(
    firstName: 'Sample',
    lastName: 'Customer',
    nationalCode: '0081234562',
    mobile: '09120000000',
  );

  setUp(() {
    SharedPreferences.setMockInitialValues({});
    device = SecureStorageTestDriver()..install();
  });
  tearDown(() {
    debugDefaultTargetPlatformOverride = null;
    device.uninstall();
  });

  test('Android restart discards the saved token and requires login', () async {
    debugDefaultTargetPlatformOverride = TargetPlatform.android;
    final first = createAccessTokenStore();
    await first.replace('synthetic-final-token');

    final restarted = createAccessTokenStore();
    await restarted.restore();
    expect(restarted.accessToken, isNull);
    expect(device.methods, kIsWeb ? isEmpty : ['write', 'delete']);
  });

  test('non-Android platforms never read or write persistent tokens', () async {
    debugDefaultTargetPlatformOverride = TargetPlatform.iOS;
    device.values[SecureStorageTestDriver.tokenKey] = 'synthetic-old-token';
    final first = createAccessTokenStore();
    await first.replace('synthetic-final-token');
    expect(first.accessToken, 'synthetic-final-token');
    final restarted = createAccessTokenStore();
    await restarted.restore();
    expect(restarted.accessToken, isNull);
    await first.clear();
    expect(first.accessToken, isNull);
    expect(device.methods, isEmpty);
  });

  test(
    'logout deletes only the login token and prevents restoration',
    () async {
      device.values['unrelated'] = 'retained';
      final first = AccessTokenStore(storage: const FlutterSecureStorage());
      await first.replace('synthetic-final-token');
      await first.clear();
      expect(first.accessToken, isNull);
      final restarted = AccessTokenStore(storage: const FlutterSecureStorage());
      await restarted.restore();
      expect(restarted.accessToken, isNull);
      expect(device.values, {'unrelated': 'retained'});
    },
  );

  for (final stored in [null, '', '   ']) {
    test('missing or blank stored token does not resume: $stored', () async {
      if (stored != null) {
        device.values[SecureStorageTestDriver.tokenKey] = stored;
      }
      final store = AccessTokenStore(storage: const FlutterSecureStorage());
      await store.restore();
      expect(store.accessToken, isNull);
    });
  }

  test('unreadable storage requires login without crashing startup', () async {
    device.failingMethod = 'delete';
    final store = AccessTokenStore(storage: const FlutterSecureStorage());
    await store.restore();
    expect(store.accessToken, isNull);
  });

  test('token is published only after its secure write succeeds', () async {
    device.writeCompletion = Completer<void>();
    final store = AccessTokenStore(storage: const FlutterSecureStorage());
    final saving = store.replace('synthetic-final-token');
    expect(store.accessToken, isNull);
    device.writeCompletion!.complete();
    await saving;
    expect(store.accessToken, 'synthetic-final-token');
  });

  test(
    'failed write never falls back to an authenticated memory token',
    () async {
      device.failingMethod = 'write';
      final store = AccessTokenStore(storage: const FlutterSecureStorage());
      await expectLater(
        store.replace('synthetic-token'),
        throwsA(isA<PlatformException>()),
      );
      expect(store.accessToken, isNull);
      expect(device.values, isEmpty);
    },
  );

  test(
    'failed deletion is reported instead of claiming token removal',
    () async {
      final store = AccessTokenStore(storage: const FlutterSecureStorage());
      await store.replace('synthetic-token');
      device.failingMethod = 'delete';
      await expectLater(store.clear(), throwsA(isA<PlatformException>()));
      expect(store.accessToken, 'synthetic-token');
      expect(
        device.values[SecureStorageTestDriver.tokenKey],
        'synthetic-token',
      );
    },
  );

  test(
    'profile follows token replacement only after its write succeeds',
    () async {
      final customers = CustomerSessionStore();
      final store = AccessTokenStore(
        storage: const FlutterSecureStorage(),
        customerSessionStore: customers,
      );
      await store.replace('first-token');
      customers.replace(customer);
      device.writeCompletion = Completer<void>();
      final replacement = store.replace('second-token');
      expect(store.accessToken, 'first-token');
      expect(customers.customer, customer);
      device.writeCompletion!.complete();
      await replacement;
      expect(store.accessToken, 'second-token');
      expect(customers.customer, isNull);
      expect(device.values, {SecureStorageTestDriver.tokenKey: 'second-token'});
    },
  );

  test(
    'failed token writes and deletion retain their associated profile',
    () async {
      final store = AccessTokenStore(storage: const FlutterSecureStorage());
      await store.replace('first-token');
      store.customerSessionStore.replace(customer);
      device.failingMethod = 'write';
      await expectLater(
        store.replace('second-token'),
        throwsA(isA<PlatformException>()),
      );
      expect(store.accessToken, 'first-token');
      expect(store.customerSessionStore.customer, customer);
      device.failingMethod = 'delete';
      await expectLater(store.clear(), throwsA(isA<PlatformException>()));
      expect(store.accessToken, 'first-token');
      expect(store.customerSessionStore.customer, customer);
      device.failingMethod = null;
      await store.clear();
      expect(store.accessToken, isNull);
      expect(store.customerSessionStore.customer, isNull);
      expect(device.values, isEmpty);
    },
  );

  test('token-only restore clears an earlier in-memory identity', () async {
    final customers = CustomerSessionStore()..replace(customer);
    device.values[SecureStorageTestDriver.tokenKey] = 'saved-token';
    final store = AccessTokenStore(
      storage: const FlutterSecureStorage(),
      customerSessionStore: customers,
    );
    await store.restore();
    expect(store.accessToken, isNull);
    expect(customers.customer, isNull);
    customers.replace(customer);
    device.failingMethod = 'delete';
    await store.restore();
    expect(store.accessToken, isNull);
    expect(customers.customer, isNull);
  });

  test(
    'factory shares the supplied profile owner without persisting PII',
    () async {
      debugDefaultTargetPlatformOverride = TargetPlatform.android;
      final customers = CustomerSessionStore();
      final store = createAccessTokenStore(customerSessionStore: customers);
      expect(identical(store.customerSessionStore, customers), isTrue);
      await store.replace('saved-token');
      customers.replace(customer);
      expect(customer.toString(), isNot(contains(customer.nationalCode)));
      expect(
        device.values,
        kIsWeb ? isEmpty : {SecureStorageTestDriver.tokenKey: 'saved-token'},
      );
      await store.clear();
      expect(customers.customer, isNull);
    },
  );

  test('customer and full check-sms data remain in RAM only', () async {
    final customers = createCustomerSessionStore();
    final data = CustomerSessionData(
      customer: SessionCustomerProfile(
        customerCode: '7000000',
        firstName: 'Sample',
        lastName: 'Customer',
        nationalCode: '0081234562',
      ),
      deposits: [SessionDepositDetails(depositNumber: '10.7000000.1')],
    );
    final store = createAccessTokenStore(customerSessionStore: customers);
    await store.replace('synthetic-token');
    customers.replace(customer, data: data);
    expect(customers.customer, customer);
    expect(customers.data, data);
    expect((await SharedPreferences.getInstance()).getKeys(), isEmpty);

    final restarted = createAccessTokenStore(customerSessionStore: customers);
    await restarted.restore();
    expect(restarted.accessToken, isNull);
    expect(customers.customer, isNull);
    expect(customers.data, isNull);
    expect((await SharedPreferences.getInstance()).getKeys(), isEmpty);
  });
}
