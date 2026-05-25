import '../entities/user.dart';

abstract class AuthRepository {
  Stream<UserEntity?> authStateChanges();
  UserEntity? getCurrentUser();

  Future<UserEntity?> signInWithEmailAndPassword({
    required String email,
    required String password,
  });

  Future<UserEntity?> signUpWithEmailAndPassword({
    required String email,
    required String password,
    required String username,
  });

  Future<UserEntity?> signInWithGoogle();

  Future<UserEntity?> signInWithFacebook();

  Future<void> sendPasswordResetEmail({required String email});

  Future<void> signOut();
}

