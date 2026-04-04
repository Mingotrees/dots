import '../entities/user_profile.dart';
import '../repositories/user_profile_repository.dart';

class ReadUserProfile {
  const ReadUserProfile(this._repository);

  final UserProfileRepository _repository;

  Future<UserProfileEntity?> call(String uid) {
    return _repository.readUserProfile(uid);
  }
}
