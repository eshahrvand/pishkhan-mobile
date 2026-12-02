import 'dart:async';
import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:pishkhan_mobile/core/security/access_token_store.dart';
import 'package:pishkhan_mobile/core/security/customer_session_store.dart';

import '../../support/secure_storage_test_driver.dart';

class ControlledPreferences extends Fake implements SharedPreferences {
  ControlledPreferences(this.delegate);
  final SharedPreferences delegate;
  bool rejectWrites = false, rejectRemoval = false;
  @override
  String? getString(String key) => delegate.getString(key);
  @override
  Set<String> getKeys() => delegate.getKeys();
  @override
  Future<bool> setString(String key, String value) =>
      rejectWrites ? Future.value(false) : delegate.setString(key, value);
  @override
  Future<bool> remove(String key) =>
      rejectRemoval ? Future.value(false) : delegate.remove(key);
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  late SecureStorageTestDriver device;
  late ControlledPreferences prefs;
  late DateTime time;
  final customer = SessionCustomer(
    firstName: 'Sample',
    lastName: 'Customer',
    nationalCode: '0081234562',
    mobile: '09120000000',
    deposits: const [SessionDeposit(number: '10.7000000.1')],
  );
  AccessTokenStore store() => AccessTokenStore(
    storage: const FlutterSecureStorage(),
    preferences: () async => prefs,
    now: () => time,
  );
  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    prefs = ControlledPreferences(await SharedPreferences.getInstance());
    device = SecureStorageTestDriver()..install();
    time = DateTime.utc(2026, 12, 2, 10);
  });
  tearDown(() => device.uninstall());
  test('restores the matching customer and original deadline before thirty minutes', () async {
    final first = store();
    await first.replace('final-token', customer: customer);
    final issued = first.issuedAt;
    expect(
      jsonEncode([for (final key in prefs.getKeys()) prefs.getString(key)]),
      isNot(contains('final-token')),
    );
    time = time.add(const Duration(minutes: 29, seconds: 59));
    final restarted = store();
    await restarted.restore();
    expect(restarted.accessToken, 'final-token');
    expect(restarted.customerSessionStore.customer, customer);
    expect(restarted.issuedAt, issued);
    expect(
      restarted.remainingValidity.inMilliseconds,
      inInclusiveRange(1, 1000),
    );
  });
  for (final age in [
    const Duration(minutes: 30),
    const Duration(minutes: 45),
    const Duration(seconds: -1),
  ]) {
    test('rejects expired or future-issued credentials: $age', () async {
      await store().replace('final-token', customer: customer);
      time = time.add(age);
      final restarted = store();
      await restarted.restore();
      expect(restarted.accessToken, isNull);
      expect(restarted.customerSessionStore.customer, isNull);
      expect(device.values, isEmpty);
      expect(prefs.getKeys(), isEmpty);
    });
  }
  test('expiry clears RAM and disk at the exact deadline', () async {
    final active = store();
    await active.replace('final-token', customer: customer);
    time = time.add(const Duration(minutes: 30));
    expect(active.accessToken, isNull);
    await active.expireIfNeeded();
    expect(active.customerSessionStore.customer, isNull);
    expect(device.values, isEmpty);
    expect(prefs.getKeys(), isEmpty);
  });
  test(
    'a false preference write preserves the previous complete session',
    () async {
      final active = store();
      await active.replace('first-token', customer: customer);
      prefs.rejectWrites = true;
      await expectLater(
        active.replace('second-token', customer: customer),
        throwsStateError,
      );
      expect(active.accessToken, 'first-token');
      prefs.rejectWrites = false;
      final restarted = store();
      await restarted.restore();
      expect(restarted.accessToken, 'first-token');
      expect(restarted.customerSessionStore.customer, customer);
    },
  );
  test('failed secure commit preserves the old token and old snapshot after restart', () async {
    final active = store();
    await active.replace('first-token', customer: customer);
    device.failingMethod = 'write';
    await expectLater(
      active.replace('second-token', customer: customer),
      throwsA(isA<PlatformException>()),
    );
    expect(active.accessToken, 'first-token');
    device.failingMethod = null;
    final restarted = store();
    await restarted.restore();
    expect(restarted.accessToken, 'first-token');
    expect(restarted.customerSessionStore.customer, customer);
    expect(prefs.getKeys().length, 1);
  });
  test('out-of-range acquisition time cannot crash startup', () async {
    await store().replace('final-token', customer: customer);
    final credentials = jsonDecode(
      device.values[SecureStorageTestDriver.tokenKey]!,
    ) as Map<String, dynamic>;
    credentials['issuedAt'] = 8640000000000001;
    device.values[SecureStorageTestDriver.tokenKey] = jsonEncode(credentials);
    final restarted = store();
    await restarted.restore();
    expect(restarted.accessToken, isNull);
    expect(restarted.customerSessionStore.customer, isNull);
  });

  test(
    'profile from a different snapshot is never paired with the token',
    () async {
      await store().replace('final-token', customer: customer);
      final key = prefs.getKeys().single;
      final snapshot =
          jsonDecode(prefs.getString(key)!) as Map<String, dynamic>;
      snapshot['snapshotId'] = 'another-session';
      await prefs.setString(key, jsonEncode(snapshot));
      final restarted = store();
      await restarted.restore();
      expect(restarted.accessToken, isNull);
      expect(restarted.customerSessionStore.customer, isNull);
    },
  );
  test(
    'failed secure deletion preserves the current memory session for retry',
    () async {
      final active = store();
      await active.replace('final-token', customer: customer);
      device.failingMethod = 'delete';
      await expectLater(active.clear(), throwsA(isA<PlatformException>()));
      expect(active.accessToken, 'final-token');
      expect(active.customerSessionStore.customer, customer);
      device.failingMethod = null;
      final restarted = store();
      await restarted.restore();
      expect(restarted.accessToken, 'final-token');
      expect(restarted.customerSessionStore.customer, customer);
      await active.clear();
      expect(active.accessToken, isNull);
      expect(active.customerSessionStore.customer, isNull);
    },
  );
  test(
    'credential replacement is not published before secure storage completes',
    () async {
      final active = store();
      device.writeCompletion = Completer<void>();
      final saving = active.replace('final-token', customer: customer);
      await Future<void>.delayed(Duration.zero);
      expect(active.accessToken, isNull);
      device.writeCompletion!.complete();
      await saving;
      expect(active.accessToken, 'final-token');
    },
  );
  test('expired disk cleanup cannot delete a new concurrent login', () async {
    final active = store();
    await active.replace('first-token', customer: customer);
    time = time.add(const Duration(minutes: 30));
    final expiring = active.expireIfNeeded();
    final signingIn = active.replace('new-token', customer: customer);
    await Future.wait([expiring, signingIn]);
    final restarted = store();
    await restarted.restore();
    expect(restarted.accessToken, 'new-token');
    expect(restarted.customerSessionStore.customer, customer);
  });
  test('expired access is denied even when disk deletion fails', () async {
    final active = store();
    await active.replace('final-token', customer: customer);
    device.failingMethod = 'delete';
    time = time.add(const Duration(minutes: 30));
    await active.expireIfNeeded();
    expect(active.accessToken, isNull);
    expect(active.customerSessionStore.customer, isNull);
    expect(prefs.getKeys(), isEmpty);
    final restarted = store();
    await restarted.restore();
    expect(restarted.accessToken, isNull);
  });
}
