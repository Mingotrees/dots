import 'package:dots/src/features/authentication/domain/entities/user.dart';
import '../models/user_model.dart';
import '../../domain/repositories/auth_repository.dart';
import '../datasources/firebase_auth_datasource.dart';

class AuthRepositoryImpl implements AuthRepository {
  final FirebaseAuthDatasource _datasource;

  AuthRepositoryImpl(this._datasource);

  @override
  Stream<UserEntity?> authStateChanges() => _datasource.authStateChanges();

  @override
  Future<UserEntity?> signInWithEmailAndPassword({
    required String email, required String password
  }) {
    return _datasource.signInWithEmailAndPassword(
      email: email, 
      password: password
      );
  }

  @override
  Future<void> signOut() => _datasource.signOut();

  @override
  Future<UserEntity?> signUpWithEmailAndPassword({
    required String email, required String password
  }) {
    return _datasource.signUpWithEmailAndPassword(
      email: email, 
      password: password
      );    
  }
  
  @override
  UserEntity? getCurrentUser() => _datasource.getCurrentUser();
  
}