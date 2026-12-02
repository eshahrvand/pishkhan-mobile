import 'dart:convert';
import 'dart:math';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'customer_session_store.dart';

/// Credentials and their matching profile have one owner and one acquisition time.
class AccessTokenStore extends ChangeNotifier {
  AccessTokenStore({
    this.storage,
    this.preferences,
    CustomerSessionStore? customerSessionStore,
    DateTime Function()? now,
  }) : customerSessionStore = customerSessionStore ?? CustomerSessionStore(),
       _now = now ?? DateTime.now;
  static const validity = Duration(minutes: 30);
  static const _tokenKey = 'auth.access_token.v1';
  static const _snapshotPrefix = 'auth.session_snapshot.v2.';
  final FlutterSecureStorage? storage;
  final Future<SharedPreferences> Function()? preferences;
  final CustomerSessionStore customerSessionStore;
  final DateTime Function() _now;
  final _elapsed = Stopwatch();
  Duration _remainingAtLoad = Duration.zero;
  String? _accessToken, _snapshotId;
  DateTime? _issuedAt;
  DateTime? get issuedAt => _issuedAt;
  String? get accessToken =>
      remainingValidity > Duration.zero ? _accessToken : null;
  Duration get remainingValidity {
    final issued = _issuedAt;
    if (issued == null) return Duration.zero;
    final age = _now().toUtc().difference(issued);
    if (age.isNegative) return Duration.zero;
    final wall = validity - age;
    final monotonic = _remainingAtLoad - _elapsed.elapsed;
    final remaining = wall < monotonic ? wall : monotonic;
    return remaining.isNegative ? Duration.zero : remaining;
  }

  Future<void>? _pendingMutation;
  Future<void> _serialize(Future<void> Function() operation) {
    final pending = _pendingMutation;
    final result = pending == null
        ? operation()
        : pending.then((_) => operation());
    final completion = result.then<void>(
      (_) {},
      onError: (Object _, StackTrace _) {},
    );
    _pendingMutation = completion;
    completion.whenComplete(() {
      if (identical(_pendingMutation, completion)) _pendingMutation = null;
    });
    return result;
  }

  Future<void> restore() => _serialize(_restore);
  Future<void> _restore() async {
    _resetMemory();
    try {
      final raw = await storage?.read(key: _tokenKey);
      if (raw == null) return;
      final credentials = jsonDecode(raw) as Map<String, dynamic>;
      final token = credentials['token'] as String;
      final id = credentials['snapshotId'] as String;
      final issued = DateTime.fromMillisecondsSinceEpoch(
        credentials['issuedAt'] as int,
        isUtc: true,
      );
      final age = _now().toUtc().difference(issued);
      if (token.trim().isEmpty ||
          id.isEmpty ||
          age.isNegative ||
          age >= validity) {
        throw const FormatException('Expired session');
      }
      SessionCustomer? customer;
      CustomerSessionData? data;
      final loader = preferences;
      if (loader != null) {
        final prefs = await loader();
        final snapshot = jsonDecode(
          prefs.getString('$_snapshotPrefix$id') ?? 'null',
        ) as Map<String, dynamic>;
        if (snapshot['snapshotId'] != id ||
            snapshot['issuedAt'] != issued.millisecondsSinceEpoch) {
          throw const FormatException('Mismatched session');
        }
        customer = SessionCustomer.fromJson(
          snapshot['customer'] as Map<String, dynamic>,
        );
        final full = snapshot['data'];
        data = full == null
            ? null
            : CustomerSessionData.fromJson(full as Map<String, dynamic>);
        if (data != null &&
            data.customer.nationalCode != customer.nationalCode) {
          throw const FormatException('Mismatched customer');
        }
      }
      _publish(token, id, issued, customer, data);
    } on FormatException {
      await _discardInvalidSession();
    } on TypeError {
      await _discardInvalidSession();
    } on RangeError {
      await _discardInvalidSession();
    } on PlatformException {
      await _discardInvalidSession();
    }
  }

  Future<void> replace(
    String token, {
    SessionCustomer? customer,
    CustomerSessionData? data,
  }) {
    final issued = _now().toUtc();
    return _serialize(() => _replace(token, customer, data, issued));
  }

  Future<void> _replace(
    String token,
    SessionCustomer? customer,
    CustomerSessionData? data,
    DateTime issued,
  ) async {
    final random = Random.secure();
    final id = List.generate(
      16,
      (_) => random.nextInt(256).toRadixString(16).padLeft(2, '0'),
    ).join();
    final loader = preferences;
    final prefs = loader == null ? null : await loader();
    // A new slot preserves the previous valid pair if the credential write fails.
    try {
      if (prefs != null) {
        final saved = await prefs.setString(
          '$_snapshotPrefix$id',
          jsonEncode({
            'snapshotId': id,
            'issuedAt': issued.millisecondsSinceEpoch,
            if (customer != null) 'customer': customer.toJson(),
            if (data != null) 'data': data.toJson(),
          }),
        );
        if (!saved) throw StateError('Could not save session snapshot');
      }
      await storage?.write(
        key: _tokenKey,
        value: jsonEncode({
          'token': token,
          'snapshotId': id,
          'issuedAt': issued.millisecondsSinceEpoch,
        }),
      );
    } catch (_) {
      await _removeSnapshotQuietly(prefs, id);
      rethrow;
    }
    final previousId = _snapshotId;
    _publish(token, id, issued, customer, data);
    await _removeSnapshotQuietly(prefs, previousId);
  }

  Future<void> clear() => _serialize(_clear);
  Future<void> _clear() async {
    final loader = preferences;
    final prefs = loader == null ? null : await loader();
    final id = _snapshotId;
    final previousSnapshot = prefs != null && id != null
        ? prefs.getString('$_snapshotPrefix$id')
        : null;
    if (prefs != null && id != null) {
      final removed = await prefs.remove('$_snapshotPrefix$id');
      if (!removed) throw StateError('Could not remove session snapshot');
    }
    try {
      await storage?.delete(key: _tokenKey);
    } catch (_) {
      if (prefs != null && id != null && previousSnapshot != null) {
        final saved = await prefs.setString(
          '$_snapshotPrefix$id',
          previousSnapshot,
        );
        if (!saved) {
          throw StateError('Could not restore session after failed logout');
        }
      }
      rethrow;
    }
    _resetMemory();
    notifyListeners();
  }

  /// Expiry denies access immediately, independently of disk cleanup success.
  Future<void> expireIfNeeded() async {
    if (_accessToken == null || remainingValidity > Duration.zero) return;
    _resetMemory();
    notifyListeners();
    await _serialize(() async {
      if (_snapshotId == null) await _discardInvalidSession();
    });
  }

  void _publish(
    String token,
    String id,
    DateTime issued,
    SessionCustomer? customer,
    CustomerSessionData? data,
  ) {
    _accessToken = token;
    _snapshotId = id;
    _issuedAt = issued;
    _remainingAtLoad = validity - _now().toUtc().difference(issued);
    _elapsed.reset();
    _elapsed.start();
    customerSessionStore.clear();
    if (customer != null) customerSessionStore.replace(customer, data: data);
    notifyListeners();
  }

  void _resetMemory() {
    _accessToken = null;
    _snapshotId = null;
    _issuedAt = null;
    _elapsed.stop();
    customerSessionStore.clear();
  }

  Future<void> _discardInvalidSession() async {
    _resetMemory();
    try {
      await storage?.delete(key: _tokenKey);
    } catch (_) {
      // The persisted deadline still prevents restoration of an expired token.
    }
    try {
      final loader = preferences;
      if (loader != null) {
        final prefs = await loader();
        for (final key in prefs.getKeys().where(
          (key) => key.startsWith(_snapshotPrefix),
        )) {
          await prefs.remove(key);
        }
      }
    } catch (_) {
      /* Invalid records are never accepted on a later restore. */
    }
  }

  Future<void> _removeSnapshotQuietly(
    SharedPreferences? prefs,
    String? id,
  ) async {
    if (prefs == null || id == null) return;
    try {
      await prefs.remove('$_snapshotPrefix$id');
    } catch (_) {
      /* Cleanup must not reject an already committed login. */
    }
  }
}

AccessTokenStore createAccessTokenStore({
  CustomerSessionStore? customerSessionStore,
}) => AccessTokenStore(
  storage: const FlutterSecureStorage(),
  preferences: SharedPreferences.getInstance,
  customerSessionStore: customerSessionStore,
);
