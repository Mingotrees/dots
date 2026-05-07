import '../entities/leaderboard_entry.dart';
import '../repositories/socials_repository.dart';

class SearchUsers {
  final SocialsRepository repository;

  const SearchUsers(this.repository);

  Future<List<LeaderboardEntry>> call(String query) {
    return repository.searchUsers(query);
  }
}
