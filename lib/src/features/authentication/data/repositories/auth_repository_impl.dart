import '../../domain/entities/user.dart';
import '../../domain/repositories/auth_repository.dart';
import '../datasources/firebase_auth_datasource.dart';
import 'package:firebase_auth/firebase_auth.dart' as firebase_auth;

class AuthRepositoryImpl implements AuthRepository {
  final FirebaseAuthDatasource datasource;

  AuthRepositoryImpl(this.datasource);

  @override
  Future<UserEntity?> signIn(String email, String password) async {
    final firebase_auth.User? user = await datasource.signIn(email, password);
    return _toEntity(user);
  }

  @override
  Future<UserEntity?> register(String email, String password) async {
    final firebase_auth.User? user = await datasource.register(email, password);
    return _toEntity(user);
  }

  @override
  Future<void> signOut() => datasource.signOut();

  @override
  Stream<UserEntity?> get authStateChanges =>
      datasource.authStateChanges.map(_toEntity);

  UserEntity? _toEntity(firebase_auth.User? user) {
    if (user == null) {
      return null;
    }

    return UserEntity(
      uid: user.uid,
      email: user.email,
      displayName: user.displayName,
    );
  }
}