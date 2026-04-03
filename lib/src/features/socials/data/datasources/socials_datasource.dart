import '../models/leaderboard_entry_model.dart';

abstract class SocialsDataSource {
  Future<List<LeaderboardEntryModel>> getLeaderboard();
  Future<LeaderboardEntryModel> getCurrentUserRank();
}
