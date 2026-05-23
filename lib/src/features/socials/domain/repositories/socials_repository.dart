import '../entities/leaderboard_entry.dart';

abstract class SocialsRepository {
  Future<List<LeaderboardEntry>> getLeaderboard();
  Future<LeaderboardEntry> getCurrentUserRank();
  Future<List<LeaderboardEntry>> searchUsers(String query);
  Future<void> sendFriendRequest(String targetUid);
}
