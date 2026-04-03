import '../entities/user.dart';
import '../repositories/auth_repository.dart';

class SignUpWithEmailAndPassword {
  const SignUpWithEmailAndPassword(this._repository);

  final AuthRepository _repository;

  Future<UserEntity?> call({
    required String email,
    required String password,
    required String username,
  }) {
    return _repository.signUpWithEmailAndPassword(
      email: email,
      password: password,
      username: username,
    );
  }
}
