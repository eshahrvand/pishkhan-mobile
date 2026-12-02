import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:pishkhan_mobile/core/di/injection_container.dart';
import 'package:pishkhan_mobile/core/security/access_token_store.dart';

import 'dart:async';

/// Restores the authenticated session only before its fixed thirty-minute expiry.
class RouterSession extends ChangeNotifier {
  /// Isolated router scope; also used by navigation tests.
  RouterSession([this._authenticated = false]) : _tokens = null;

  RouterSession.managed()
    : _authenticated = false,
      _tokens = getIt<AccessTokenStore>() {
    _tokens!.addListener(_credentialsChanged);
  }

  final AccessTokenStore? _tokens;
  Timer? _expiry;

  void _credentialsChanged() {
    if (_authenticated) _synchronize();
  }

  void _synchronize() {
    _expiry?.cancel();
    final authenticated = _tokens!.accessToken != null;
    if (_authenticated && !authenticated) _hasEndedSession = true;
    _authenticated = authenticated;
    if (_authenticated) {
      _expiry = Timer(_tokens.remainingValidity, checkExpiration);
    } else {
      pendingExtra = null;
    }
    notifyListeners();
  }

  Future<void> checkExpiration() async {
    await _tokens?.expireIfNeeded();
    if (_tokens != null && _authenticated) _synchronize();
  }

  /// Legacy records without a bound acquisition time are never trusted.
  static Future<RouterSession> restore() async {
    final preferences = await SharedPreferences.getInstance();
    await preferences.remove('prototype.authenticated.v1');
    // Older builds persisted customer PII here. Never restore or retain it.
    final removed = await preferences.remove('auth.customer_session.v1');
    if (!removed) {
      throw StateError('Could not remove legacy customer session data');
    }
    final session = RouterSession.managed();
    await session._tokens!.restore();
    session._synchronize();
    return session;
  }

  bool _authenticated;
  bool _hasEndedSession = false;
  bool get hasEndedSession => _hasEndedSession;
  Object? pendingExtra;
  bool get isAuthenticated => _authenticated;

  Future<void> signIn() async {
    if (_tokens != null && _tokens.accessToken == null) {
      throw StateError('No bank login token is available');
    }
    _hasEndedSession = false;
    _authenticated = true;
    if (_tokens != null) _synchronize();
    notifyListeners();
  }

  Future<void> signOut() async {
    await _tokens?.clear();
    _hasEndedSession = true;
    _authenticated = false;
    pendingExtra = null;
    notifyListeners();
  }

  Object? takePendingExtra() {
    final extra = pendingExtra;
    pendingExtra = null;
    return extra;
  }

  @override
  void dispose() {
    _expiry?.cancel();
    _tokens?.removeListener(_credentialsChanged);
    super.dispose();
  }
}
