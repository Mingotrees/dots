import '../entities/user.dart';
import '../repositories/auth_repository.dart';

class WatchAuthState {
  const WatchAuthState(this._repository);

  final AuthRepository _repository;

  Stream<UserEntity?> call() {
    return _repository.authStateChanges();
  }
}
