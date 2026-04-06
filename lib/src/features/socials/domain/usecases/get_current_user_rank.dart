import '../entities/leaderboard_entry.dart';
import '../repositories/socials_repository.dart';

class GetCurrentUserRank {
  final SocialsRepository repository;

  const GetCurrentUserRank(this.repository);

  Future<LeaderboardEntry> call() {
    return repository.getCurrentUserRank();
  }
}
