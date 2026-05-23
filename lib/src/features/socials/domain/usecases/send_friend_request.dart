import '../repositories/socials_repository.dart';

class SendFriendRequest {
  final SocialsRepository repository;
  const SendFriendRequest(this.repository);
  Future<void> call(String targetUid) {
    return repository.sendFriendRequest(targetUid);
  }
}
