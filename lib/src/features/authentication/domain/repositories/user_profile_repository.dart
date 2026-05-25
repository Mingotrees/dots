import '../entities/user_profile.dart';

abstract class UserProfileRepository {
  Future<UserProfileEntity?> readUserProfile(String uid);

  Future<void> updateUserProfile(UserProfileEntity profile);

  Future<void> updateFields(String uid, Map<String, dynamic> fields);

  Future<void> updateUsername(String uid, String username);

  Future<bool> isUsernameAvailable(String username);

  Future<void> deleteUserProfile(String uid);
}
