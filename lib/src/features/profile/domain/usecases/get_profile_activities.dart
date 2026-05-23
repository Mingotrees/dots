import '../entities/profile_activity.dart';
import '../repositories/profile_repository.dart';

class GetProfileActivities {
  final ProfileRepository repository;

  GetProfileActivities(this.repository);

  Future<List<ProfileActivity>> call() {
    return repository.getActivities();
  }
}
