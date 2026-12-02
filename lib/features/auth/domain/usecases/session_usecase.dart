import 'package:pishkhan_mobile/core/result/result.dart';

import '../entities/session_account.dart';
import '../repositories/session_repository.dart';

class FetchSessionAccountUseCase {
  const FetchSessionAccountUseCase(this.repository);
  final SessionRepository repository;
  Future<Result<SessionAccount>> call() => repository.fetchAccount();
}

class SignOutUseCase {
  const SignOutUseCase(this.repository);
  final SessionRepository repository;
  Future<Result<void>> call() => repository.signOut();
}
