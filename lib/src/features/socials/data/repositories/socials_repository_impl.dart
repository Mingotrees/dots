import '../../domain/entities/leaderboard_entry.dart';
import '../../domain/repositories/socials_repository.dart';
import '../datasources/socials_datasource.dart';

class SocialsRepositoryImpl implements SocialsRepository {
  final SocialsDataSource dataSource;

  const SocialsRepositoryImpl(this.dataSource);

  @override
  Future<List<LeaderboardEntry>> getLeaderboard() async {
    final models = await dataSource.getLeaderboard();
    return models.map((model) => model.toEntity()).toList();
  }

  @override
  Future<LeaderboardEntry> getCurrentUserRank() async {
    final model = await dataSource.getCurrentUserRank();
    return model.toEntity();
  }

  @override
  Future<List<LeaderboardEntry>> searchUsers(String query) async {
    final models = await dataSource.searchUsers(query);
    return models.map((model) => model.toEntity()).toList();
  }

  @override
  Future<void> sendFriendRequest(String targetUid) {
    return dataSource.sendFriendRequest(targetUid);
  }
}
