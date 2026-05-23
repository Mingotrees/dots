import '../entities/friend_request.dart';
import '../repositories/profile_repository.dart';

class GetFriendRequests {
  final ProfileRepository repository;

  GetFriendRequests(this.repository);

  Future<List<FriendRequest>> call() {
    return repository.getFriendRequests();
  }
}
