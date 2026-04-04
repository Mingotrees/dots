import '../entities/user.dart';
import '../repositories/auth_repository.dart';

class SignInWithFacebook {
  const SignInWithFacebook(this._repository);

  final AuthRepository _repository;

  Future<UserEntity?> call() {
    return _repository.signInWithFacebook();
  }
}
