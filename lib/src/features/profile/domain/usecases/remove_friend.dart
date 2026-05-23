import '../repositories/profile_repository.dart';

class RemoveFriend {
  final ProfileRepository repository;

  RemoveFriend(this.repository);

  Future<void> call(String friendUid) {
    return repository.removeFriend(friendUid);
  }
}
