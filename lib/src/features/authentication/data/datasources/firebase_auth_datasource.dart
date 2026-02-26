import 'package:firebase_auth/firebase_auth.dart' as fb;
import '../models/user_model.dart';

class FirebaseAuthDatasource {
  final fb.FirebaseAuth _auth;

  FirebaseAuthDatasource({fb.FirebaseAuth? auth}): _auth = auth ?? fb.FirebaseAuth.instance;

  Stream<UserModel?> authStateChanges(){
    return _auth.authStateChanges().map(
      (user) => user == null ? null : UserModel.fromFirebase(user),
    );
  }

  UserModel? getCurrentUser(){
    final user = _auth.currentUser;
    return user == null ? null : UserModel.fromFirebase(user);
  }

  Future<UserModel?> signInWithEmailAndPassword({
    required String email,
    required String password,
  }) async {
    final credential = await _auth.signInWithEmailAndPassword(
      email: email, 
      password: password
    );
    final user = credential.user;
    return user == null ? null : UserModel.fromFirebase(user);
  }

  Future<UserModel?> signUpWithEmailAndPassword({
    required String email,
    required String password,
  }) async {
    final credential = await _auth.createUserWithEmailAndPassword(
      email: email, 
      password: password
    );
    final user = credential.user;
    return user == null ?  null : UserModel.fromFirebase(user);
  }

  Future<UserModel?> signInWithGoogle() async {
    final googleProvider = fb.GoogleAuthProvider();
    final credential = await _auth.signInWithPopup(googleProvider);
    final user = credential.user;
    return user == null ? null : UserModel.fromFirebase(user);
  }

  Future<void> signOut() => _auth.signOut();

}