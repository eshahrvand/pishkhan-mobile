import 'package:flutter/services.dart';
import 'package:pishkhan_mobile/core/result/failure.dart';
import 'package:pishkhan_mobile/core/result/result.dart';
import 'package:pishkhan_mobile/core/security/access_token_store.dart';

import '../../domain/entities/session_account.dart';
import '../../domain/repositories/session_repository.dart';

class LocalSessionRepository implements SessionRepository {
  const LocalSessionRepository(this.tokens);
  final AccessTokenStore tokens;
  @override
  Future<Result<SessionAccount>> fetchAccount() async {
    try {
      final manifest = await rootBundle.loadString('pubspec.yaml');
      final version = RegExp(
        r'^version:\s*(\S+)',
        multiLine: true,
      ).firstMatch(manifest)?.group(1);
      if (version == null) {
        return const Err(DataFailure('session.version_unavailable'));
      }
      final customer = tokens.customerSessionStore.customer;
      return Success(
        SessionAccount(
          name: '${customer?.firstName ?? ''} ${customer?.lastName ?? ''}'
              .trim(),
          version: version,
          mobile: customer?.mobile ?? '',
        ),
      );
    } catch (_) {
      return const Err(UnexpectedFailure());
    }
  }

  @override
  Future<Result<void>> signOut() async {
    try {
      await tokens.clear();
      return const Success(null);
    } catch (_) {
      return const Err(DataFailure('session.logout_failed'));
    }
  }
}
