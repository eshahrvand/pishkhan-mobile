import 'package:dio/io.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pishkhan_mobile/core/network/data/bank_http_client_adapter_io.dart';
import 'package:pishkhan_mobile/core/network/data/dio_factory.dart';

void main() {
  test('createBankSecurityContext loads official Certum root without error', () {
    final context = createBankSecurityContext();
    expect(context, isNotNull);
    expect(certumTrustedRootCaPem, contains('-----BEGIN CERTIFICATE-----'));
  });

  test('createBankDio configures IOHttpClientAdapter on IO platforms', () {
    final dio = createBankDio();
    addTearDown(() => dio.close(force: true));
    if (!kIsWeb) {
      expect(dio.httpClientAdapter, isA<IOHttpClientAdapter>());
    }
  });
}
