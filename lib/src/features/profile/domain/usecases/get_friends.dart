import '../entities/friend.dart';
import '../repositories/profile_repository.dart';

class GetFriends {
  final ProfileRepository repository;

  GetFriends(this.repository);

  Future<List<Friend>> call() {
    return repository.getFriends();
  }
}
