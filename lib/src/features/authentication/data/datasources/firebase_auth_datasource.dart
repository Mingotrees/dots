import 'package:firebase_auth/firebase_auth.dart';

class FirebaseAuthDatasource {
  final FirebaseAuth _firebaseAuth = FirebaseAuth.instance;

  Future<User?> signIn(String email, String password) async {
    UserCredential userCred = await _firebaseAuth.signInWithEmailAndPassword(
      email: email, password: password
    );
    return userCred.user;
  }

  Future<User?> register(String email, String password) async {
    
   }

  Future<void> signOut() => _firebaseAuth.signOut();

  Stream<User?> get authStateChanges => _firebaseAuth.authStateChanges();
}