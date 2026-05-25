import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/user_profile_model.dart';

class UserProfileDatasource {
  final FirebaseFirestore _firestore;

  UserProfileDatasource({FirebaseFirestore? firestore})
      : _firestore = firestore ?? FirebaseFirestore.instance;

  CollectionReference<Map<String, dynamic>> get _users =>
      _firestore.collection('users');

  Future<void> createUserProfile(UserProfileModel profile) async {
    await _users.doc(profile.uid).set(profile.toMap());
  }

  Future<UserProfileModel?> readUserProfile(String uid) async {
    final snap = await _users.doc(uid).get();
    final data = snap.data();
    if (!snap.exists || data == null) return null;
    return UserProfileModel.fromMap(uid, data);
  }

  Future<void> updateUserProfile(UserProfileModel profile) async {
    await _users.doc(profile.uid).update(profile.toMap());
  }

  Future<void> updateFields(String uid, Map<String, dynamic> fields) async {
    await _users.doc(uid).update(fields);
  }

  Future<void> updateUsername(String uid, String username) async {
    await _users.doc(uid).update({'username': username});
    await _firestore.collection('publicUsers').doc(uid).set({
      'username': username,
      'usernameLower': username.toLowerCase(),
      'updatedAt': FieldValue.serverTimestamp(),
    }, SetOptions(merge: true));
  }

  Future<bool> isUsernameAvailable(String username) async {
    final lowered = username.trim().toLowerCase();
    final query = await _firestore
        .collection('publicUsers')
        .where('usernameLower', isEqualTo: lowered)
        .limit(1)
        .get();

    return query.docs.isEmpty;
  }

  Future<void> deleteUserProfile(String uid) async {
    await _users.doc(uid).delete();
  }
}
