import '../entities/user.dart';

abstract class AuthRepository {
  Future<UserEntity?> signIn(String email, String password);
  Future<UserEntity?> register(String email, String password);
  Future<void> signOut();
  Stream<UserEntity?> get authStateChanges;
}