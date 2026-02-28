import 'package:firebase_auth/firebase_auth.dart' as fb;
import '../models/user_model.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'dart:async';

class FirebaseAuthDatasource {
  final fb.FirebaseAuth _auth;
  final GoogleSignIn _googleSignIn;

  FirebaseAuthDatasource({fb.FirebaseAuth? auth, GoogleSignIn? googleSignIn})
      : _auth = auth ?? fb.FirebaseAuth.instance,
        _googleSignIn = googleSignIn ?? GoogleSignIn.instance;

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
      print('🔵 Starting Google Sign-In...');
      
      // Authenticate with Google
      final GoogleSignInAccount googleUser = await _googleSignIn.authenticate();
      print('✅ Google user authenticated: ${googleUser.email}');

      // Get the authentication tokens
      final GoogleSignInAuthentication googleAuth = googleUser.authentication;
      print('✅ Got authentication tokens - idToken: ${googleAuth.idToken != null}');

      // Create a Firebase credential
      final credential = fb.GoogleAuthProvider.credential(
        idToken: googleAuth.idToken,
      );
      print('✅ Created Firebase credential');

      // Sign in to Firebase
      final userCredential = await _auth.signInWithCredential(credential);
      print('✅ Signed in to Firebase: ${userCredential.user?.email}');
      
      final user = userCredential.user;
      return user == null ? null : UserModel.fromFirebase(user);

    } on GoogleSignInException catch (e) {
      print('❌ GoogleSignInException: ${e.code} - ${e.description}: ${e.details}');
      if (e.code == GoogleSignInExceptionCode.canceled) return null;
      rethrow;
    } catch (e, stack) {
      print('❌ Unexpected error during Google Sign-In: $e');
      print('Stack trace: $stack');
      rethrow;
    }
  }

  Future<void> signOut() async{
    _auth.signOut();
    _googleSignIn.signOut();
  }

}