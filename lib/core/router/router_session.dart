import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:pishkhan_mobile/core/di/injection_container.dart';
import 'package:pishkhan_mobile/core/security/access_token_store.dart';

/// Authentication belongs to the active app instance; fresh launches need OTP.
class RouterSession extends ChangeNotifier {
  /// Isolated router scope; also used by navigation tests.
  RouterSession([this._authenticated = false]) : _tokens = null;

  RouterSession.managed()
    : _authenticated = false,
      _tokens = getIt<AccessTokenStore>();

  final AccessTokenStore? _tokens;

  /// Discard legacy session data before starting a fresh, unauthenticated app.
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
    session._authenticated = session._tokens.accessToken != null;
    return session;
  }

  bool _authenticated;
  Object? pendingExtra;
  bool get isAuthenticated => _authenticated;

  Future<void> signIn() async {
    if (_tokens != null && _tokens.accessToken == null) {
      throw StateError('No bank login token is available');
    }
    _authenticated = true;
    notifyListeners();
  }

  Future<void> signOut() async {
    await _tokens?.clear();
    _authenticated = false;
    pendingExtra = null;
    notifyListeners();
  }

  Object? takePendingExtra() {
    final extra = pendingExtra;
    pendingExtra = null;
    return extra;
  }
}
