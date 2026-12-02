import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

import 'customer_session_store.dart';

/// Android securely stores the active token; other platforms use memory.
/// A fresh launch requires login because applicant data is memory-only.
class AccessTokenStore {
  AccessTokenStore({this.storage, CustomerSessionStore? customerSessionStore})
    : customerSessionStore = customerSessionStore ?? CustomerSessionStore();

  static const _tokenKey = 'auth.access_token.v1';
  final FlutterSecureStorage? storage;
  final CustomerSessionStore customerSessionStore;
  String? _accessToken;

  String? get accessToken => _accessToken;

  Future<void> restore() async {
    _accessToken = null;
    customerSessionStore.clear();
    try {
      await storage?.delete(key: _tokenKey);
    } on PlatformException {
      // Startup stays signed out even when an obsolete token cannot be deleted.
    }
  }

  Future<void> replace(String token) async {
    await storage?.write(key: _tokenKey, value: token);
    _accessToken = token;
    customerSessionStore.clear();
  }

  Future<void> clear() async {
    await storage?.delete(key: _tokenKey);
    _accessToken = null;
    customerSessionStore.clear();
  }
}

AccessTokenStore createAccessTokenStore({
  CustomerSessionStore? customerSessionStore,
}) {
  return AccessTokenStore(
    customerSessionStore: customerSessionStore,
    storage: !kIsWeb && defaultTargetPlatform == TargetPlatform.android
        ? const FlutterSecureStorage()
        : null,
  );
}
