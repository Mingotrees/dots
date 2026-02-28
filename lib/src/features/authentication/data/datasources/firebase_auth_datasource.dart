import 'package:firebase_auth/firebase_auth.dart' as fb;
import '../models/user_model.dart';
import 'package:google_sign_in/google_sign_in.dart';

class FirebaseAuthDatasource {
  final fb.FirebaseAuth _auth;
  final _googleSignIn = GoogleSignIn.instance;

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
    try {
      final GoogleSignInAccount googleUser = await _googleSignIn.authenticate();

      final idToken = googleUser.authentication.idToken;

      final credential = fb.GoogleAuthProvider.credential(
        idToken: idToken,
      );

      final userCredential = await _auth.signInWithCredential(credential);
      final user = userCredential.user;
      return user == null ? null : UserModel.fromFirebase(user);

    } on GoogleSignInException catch (e) {
      if (e.code == GoogleSignInExceptionCode.canceled) return null;
      rethrow;
    }
  }

  Future<void> signOut() async{
    _auth.signOut();
    _googleSignIn.signOut();
  }

}