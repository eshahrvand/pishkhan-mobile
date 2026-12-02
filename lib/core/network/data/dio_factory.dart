import 'package:dio/dio.dart';

import '../../config/constant.dart';
import 'bank_http_client_adapter_stub.dart'
    if (dart.library.io) 'bank_http_client_adapter_io.dart';
import 'interceptors/api_logging_interceptor.dart';

/// HTTPS transport with configurable API diagnostics and no automatic POST retries.
/// Adds the official Certum Trusted Root CA to the bank client's SecurityContext
/// so Android 13 and earlier validate `apii.rqbank.ir` without disabling TLS checks.
Dio createBankDio() {
  final dio = Dio(
    BaseOptions(
      baseUrl: AppConstants.bankBaseUrl,
      connectTimeout: AppConstants.connectTimeout,
      sendTimeout: AppConstants.sendTimeout,
      receiveTimeout: AppConstants.receiveTimeout,
      followRedirects: false,
      headers: {'Accept-Language': 'fa-IR'},
    ),
  );
  configureBankHttpClientAdapter(dio);
  if (AppConstants.apiLoggingEnabled) {
    dio.interceptors.add(ApiLoggingInterceptor());
  }
  return dio;
}
