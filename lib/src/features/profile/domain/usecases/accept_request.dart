import '../repositories/profile_repository.dart';

class AcceptRequest {
  final ProfileRepository repository;

  AcceptRequest(this.repository);

  Future<void> call(String requesterUid) {
    return repository.acceptRequest(requesterUid);
  }
}
