import 'package:firebase_auth/firebase_auth.dart' as fb;
import '../models/user_model.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'dart:async';
import 'package:flutter_facebook_auth/flutter_facebook_auth.dart';

class FirebaseAuthDatasource {
  final fb.FirebaseAuth _auth;
  final GoogleSignIn _googleSignIn;
  final FacebookAuth _facebookAuth;

  FirebaseAuthDatasource({
    fb.FirebaseAuth? auth,
    GoogleSignIn? googleSignIn,
    FacebookAuth? facebookAuth,
  })  : _auth = auth ?? fb.FirebaseAuth.instance,
        _googleSignIn = googleSignIn ?? GoogleSignIn.instance,
        _facebookAuth = facebookAuth ?? FacebookAuth.instance;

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
      // Authenticate with Google
      final GoogleSignInAccount googleUser = await _googleSignIn.authenticate();

      // Get the authentication tokens
      final GoogleSignInAuthentication googleAuth = googleUser.authentication;

      // Create a Firebase credential
      final credential = fb.GoogleAuthProvider.credential(
        idToken: googleAuth.idToken,
      );

      // Sign in to Firebase
      final userCredential = await _auth.signInWithCredential(credential);
      
      final user = userCredential.user;
      return user == null ? null : UserModel.fromFirebase(user);

    } on GoogleSignInException catch (e) {
      if (e.code == GoogleSignInExceptionCode.canceled) return null;
      rethrow;
    } catch (e, stack) {
      print('Stack trace: $stack');
      rethrow;
    }
  }

  Future<UserModel?> signInWithFacebook() async {
    final result = await _facebookAuth.login();

    if (result.status != LoginStatus.success) return null;

    final token = result.accessToken?.tokenString;
    if (token == null || token.isEmpty) return null;

    final credential = fb.FacebookAuthProvider.credential(token);
    final userCredential = await _auth.signInWithCredential(credential);

    final user = userCredential.user;
    return user == null ? null : UserModel.fromFirebase(user);
  }


  Future<void> signOut() async{
    _auth.signOut();
    _googleSignIn.signOut();
  }

}