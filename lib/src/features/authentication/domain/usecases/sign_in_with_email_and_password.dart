import '../entities/user.dart';
import '../repositories/auth_repository.dart';

class SignInWithEmailAndPassword {
  const SignInWithEmailAndPassword(this._repository);

  final AuthRepository _repository;

  Future<UserEntity?> call({
    required String email,
    required String password,
  }) {
    return _repository.signInWithEmailAndPassword(
      email: email,
      password: password,
    );
  }
}
