import '../repositories/user_profile_repository.dart';

class CheckUsernameAvailability {
  final UserProfileRepository _repository;

  CheckUsernameAvailability(this._repository);

  Future<bool> call(String username) {
    return _repository.isUsernameAvailable(username.trim());
  }
}
