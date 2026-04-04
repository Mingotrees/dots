import '../entities/leaderboard_entry.dart';

abstract class SocialsRepository {
  Future<List<LeaderboardEntry>> getLeaderboard();
  Future<LeaderboardEntry> getCurrentUserRank();
}
