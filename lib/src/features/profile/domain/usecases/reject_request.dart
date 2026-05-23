import '../repositories/profile_repository.dart';

class RejectRequest {
  final ProfileRepository repository;

  RejectRequest(this.repository);

  Future<void> call(String requesterUid) {
    return repository.rejectRequest(requesterUid);
  }
}
