import '../entities/profile_statistics.dart';
import '../repositories/profile_repository.dart';

class GetProfileStatistics {
  final ProfileRepository repository;

  GetProfileStatistics(this.repository);

  Future<ProfileStatistics> call() {
    return repository.getStatistics();
  }
}
