import '../../domain/entities/user_profile.dart';
import '../../domain/repositories/user_profile_repository.dart';
import '../datasources/user_profile_datasource.dart';
import '../models/user_profile_model.dart';

class UserProfileRepositoryImpl implements UserProfileRepository {
  final UserProfileDatasource _datasource;

  UserProfileRepositoryImpl(this._datasource);

  @override
  Future<UserProfileEntity?> readUserProfile(String uid) async {
    return _datasource.readUserProfile(uid);
  }

  @override
  Future<void> updateUserProfile(UserProfileEntity profile) async {
    await _datasource.updateUserProfile(UserProfileModel.fromEntity(profile));
  }

  @override
  Future<void> updateFields(String uid, Map<String, dynamic> fields) async {
    await _datasource.updateFields(uid, fields);
  }

  @override
  Future<void> updateUsername(String uid, String username) async {
    await _datasource.updateUsername(uid, username);
  }

  @override
  Future<bool> isUsernameAvailable(String username) async {
    return _datasource.isUsernameAvailable(username);
  }

  @override
  Future<void> deleteUserProfile(String uid) async {
    await _datasource.deleteUserProfile(uid);
  }
}
