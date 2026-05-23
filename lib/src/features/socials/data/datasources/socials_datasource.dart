import '../models/leaderboard_entry_model.dart';

abstract class SocialsDataSource {
  Future<List<LeaderboardEntryModel>> getLeaderboard();
  Future<LeaderboardEntryModel> getCurrentUserRank();
  Future<List<LeaderboardEntryModel>> searchUsers(String query);
  Future<void> sendFriendRequest(String targetUid);
}
