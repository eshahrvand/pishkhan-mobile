import 'package:pishkhan_mobile/core/result/result.dart';

import '../entities/session_account.dart';

abstract interface class SessionRepository {
  Future<Result<SessionAccount>> fetchAccount();
  Future<Result<void>> signOut();
}
