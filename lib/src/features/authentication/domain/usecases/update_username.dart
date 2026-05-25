import '../repositories/user_profile_repository.dart';

class UpdateUsername {
  final UserProfileRepository _repository;

  UpdateUsername(this._repository);

  Future<void> call({required String uid, required String username}) {
    return _repository.updateUsername(uid, username.trim());
  }
}
