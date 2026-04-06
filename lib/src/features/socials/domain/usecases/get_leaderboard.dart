import '../entities/leaderboard_entry.dart';
import '../repositories/socials_repository.dart';

class GetLeaderboard {
  final SocialsRepository repository;

  GetLeaderboard(this.repository);

  Future<List<LeaderboardEntry>> call() {
    return repository.getLeaderboard();
  }
}
