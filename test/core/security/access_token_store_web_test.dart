import 'package:flutter/foundation.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pishkhan_mobile/core/security/access_token_store.dart';
import 'package:pishkhan_mobile/core/security/customer_session_store.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  setUp(() {
    FlutterSecureStorage.setMockInitialValues({});
    SharedPreferences.setMockInitialValues({});
  });
  test('web factory restores a bound session and logout removes it (storage fakes)', () async {
    debugDefaultTargetPlatformOverride = TargetPlatform.android;
    addTearDown(() => debugDefaultTargetPlatformOverride = null);
    final first = createAccessTokenStore();
    final customer = SessionCustomer(
      firstName: 'Web',
      lastName: 'Sample',
      nationalCode: '0081234562',
      mobile: '09120000000',
    );
    await first.replace('synthetic-web-token', customer: customer);
    expect(first.accessToken, 'synthetic-web-token');
    final freshPage = createAccessTokenStore();
    await freshPage.restore();
    expect(freshPage.accessToken, 'synthetic-web-token');
    expect(freshPage.customerSessionStore.customer, customer);
    await freshPage.clear();
    final afterLogout = createAccessTokenStore();
    await afterLogout.restore();
    expect(afterLogout.accessToken, isNull);
  }, skip: !kIsWeb);
}
