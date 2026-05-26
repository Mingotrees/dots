import 'package:cloud_firestore/cloud_firestore.dart';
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
  }) : _auth = auth ?? fb.FirebaseAuth.instance,
       _googleSignIn = googleSignIn ?? GoogleSignIn.instance,
       _facebookAuth = facebookAuth ?? FacebookAuth.instance;

  Stream<UserModel?> authStateChanges() {
    return _auth.authStateChanges().map(
      (user) => user == null ? null : UserModel.fromFirebase(user),
    );
  }

  UserModel? getCurrentUser() {
    final user = _auth.currentUser;
    return user == null ? null : UserModel.fromFirebase(user);
  }

  Future<UserModel?> signInWithEmailAndPassword({
    required String email,
    required String password,
  }) async {
    final credential = await _auth.signInWithEmailAndPassword(
      email: email,
      password: password,
    );
    final user = credential.user;
    return user == null ? null : UserModel.fromFirebase(user);
  }

  Future<UserModel?> signUpWithEmailAndPassword({
    required String email,
    required String password,
    required String username,
  }) async {
    final credential = await _auth.createUserWithEmailAndPassword(
      email: email,
      password: password,
    );
    final user = credential.user;
    if (user == null) return null;

    await FirebaseFirestore.instance.collection('users').doc(user.uid).set({
      'email': user.email,
      'username': username.trim(),
      'profilePic': user.photoURL ?? '',
      'totalProductiveHours': 0,
      'currentStreak': 0,
      'longestStreak': 0,
      'friendsCount': 0,
      'pushEnabled': true,
    });

    await FirebaseFirestore.instance
        .collection('publicUsers')
        .doc(user.uid)
        .set({
          'username': username.trim(),
          'usernameLower': username.trim().toLowerCase(),
          'profilePic': user.photoURL ?? '',
          'currentStreak': 0,
          'totalProductiveHours': 0,
          'updatedAt': FieldValue.serverTimestamp(),
        }, SetOptions(merge: true));

    return UserModel.fromFirebase(user);
  }

  Future<UserModel?> signInWithGoogle() async {
    try {
      final GoogleSignInAccount googleUser = await _googleSignIn.authenticate();

      final GoogleSignInAuthentication googleAuth = googleUser.authentication;

      final credential = fb.GoogleAuthProvider.credential(
        idToken: googleAuth.idToken,
      );

      final userCredential = await _auth.signInWithCredential(credential);

      final user = userCredential.user;
      if (user == null) return null;

      await ensureUserDoc(user: user);

      return UserModel.fromFirebase(user);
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
    if (user == null) return null;

    await ensureUserDoc(user: user);
    return UserModel.fromFirebase(user);
  }

  Future<void> sendPasswordResetEmail({required String email}) async {
    final actionCodeSettings = fb.ActionCodeSettings(
      url: 'https://dots-c8e81.web.app/login',
      handleCodeInApp: true,
      androidPackageName: 'com.example.dots',
      androidInstallApp: true,
      androidMinimumVersion: '1',
    );
    await _auth.sendPasswordResetEmail(
      email: email.trim(),
      actionCodeSettings: actionCodeSettings,
    );
  }

  Future<void> signOut() async {
    _auth.signOut();
    _googleSignIn.signOut();
  }

  Future<void> ensureUserDoc({required fb.User user}) async {
    final doc = FirebaseFirestore.instance.collection('users').doc(user.uid);
    final snap = await doc.get();

    if (!snap.exists) {
      await doc.set({
        'username': user.displayName ?? '',
        'email': user.email ?? '',
        'profilePic': user.photoURL ?? '',
        'createdAt': FieldValue.serverTimestamp(),
        'totalProductiveHours': 0,
        'currentStreak': 0,
        'longestStreak': 0,
        'friendsCount': 0,
        'pushEnabled': true,
      });

      await FirebaseFirestore.instance
          .collection('publicUsers')
          .doc(user.uid)
          .set({
            'username': user.displayName ?? '',
            'usernameLower': (user.displayName ?? '').trim().toLowerCase(),
            'profilePic': user.photoURL ?? '',
            'currentStreak': 0,
            'totalProductiveHours': 0,
            'updatedAt': FieldValue.serverTimestamp(),
          }, SetOptions(merge: true));
    }
  }
}
