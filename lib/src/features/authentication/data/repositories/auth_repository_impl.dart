import 'package:dots/src/features/authentication/domain/entities/user.dart';
import 'package:dots/src/features/features.dart';
import '../../domain/repositories/auth_repository.dart';
import '../datasources/firebase_auth_datasource.dart';
import 'package:firebase_auth/firebase_auth.dart' as firebase_auth;

class AuthRepositoryImpl implements AuthRepository {
  final FirebaseAuthDatasource _dataSource;

  AuthRepositoryImpl(this._dataSource);

  @override
  Stream<UserEntity?> authStateChanges() => _dataSource.authStateChanges();

  @override
  Future<UserEntity?> signInWithEmailAndPassword({
    required String email,
    required String password,
  }) async {
    try {
      return await _dataSource.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
    } on firebase_auth.FirebaseAuthException catch (e) {
      throw LoginException.fromCode(e.code);
    } catch (_) {
      throw const LoginException();
    }
  }

  @override
  Future<void> sendPasswordResetEmail({required String email}) {
    return _dataSource.sendPasswordResetEmail(email: email);
  }

  @override
  Future<void> signOut() async {
    try {
      await _dataSource.signOut();
    } catch (_) {
      throw const SignOutException();
    }
  }

  @override
  Future<UserEntity?> signUpWithEmailAndPassword({
    required String email,
    required String password,
    required String username,
  }) async {
    try {
      return await _dataSource.signUpWithEmailAndPassword(
        email: email,
        password: password,
        username: username,
      );
    } on firebase_auth.FirebaseAuthException catch (e) {
      throw SignupException.fromCode(e.code);
    } catch (_) {
      throw const SignupException();
    }
  }

  @override
  UserEntity? getCurrentUser() => _dataSource.getCurrentUser();

  @override
  Future<UserEntity?> signInWithGoogle() async {
    try {
      return await _dataSource.signInWithGoogle();
    } on firebase_auth.FirebaseAuthException catch (e) {
      throw LoginException.fromCode(e.code);
    } catch (_) {
      throw const LoginException();
    }
  }

  @override
  Future<UserEntity?> signInWithFacebook() async {
    try {
      return await _dataSource.signInWithFacebook();
    } on firebase_auth.FirebaseAuthException catch (e) {
      throw LoginException.fromCode(e.code);
    } catch (_) {
      throw const LoginException();
    }
  }
}
