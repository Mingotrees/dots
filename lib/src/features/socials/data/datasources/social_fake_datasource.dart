/*
* CHANGE TO REAL DATASOURCE WHEN FIREBASE IS READY
* Pede ni ma delete
* */
import '../../domain/entities/leaderboard_entry.dart';
import '../../domain/repositories/socials_repository.dart';

class SocialsRepositoryFake implements SocialsRepository {
  @override
  Future<List<LeaderboardEntry>> getLeaderboard() async {
    await Future.delayed(const Duration(milliseconds: 400));

    return const [
      LeaderboardEntry(
        id: '1',
        name: 'Jose Carumba',
        rank: 1,
        streakDays: 500,
        totalHours: 10956,
        avatarUrl: '',
      ),
      LeaderboardEntry(
        id: '2',
        name: 'Lebron Germs',
        rank: 2,
        streakDays: 100,
        totalHours: 2152,
        avatarUrl: '',
      ),
      LeaderboardEntry(
        id: '3',
        name: 'Jhanell Mingo',
        rank: 3,
        streakDays: 60,
        totalHours: 1000,
        avatarUrl: '',
      ),

      LeaderboardEntry(
        id: '4',
        name: 'Nino Calunod',
        rank: 4,
        streakDays: 40,
        totalHours: 300,
        avatarUrl: '',
      ),
      LeaderboardEntry(
        id: '5',
        name: 'Stephen Curry',
        rank: 5,
        streakDays: 30,
        totalHours: 120,
        avatarUrl: '',
      ),
      LeaderboardEntry(
        id: '6',
        name: 'Cris',
        rank: 6,
        streakDays: 40,
        totalHours: 300,
        avatarUrl: '',
      ),
      LeaderboardEntry(
        id: '7',
        name: 'Boj',
        rank: 7,
        streakDays: 30,
        totalHours: 120,
        avatarUrl: '',
      ),
    ];
  }

  @override
  Future<LeaderboardEntry> getCurrentUserRank() async {
    return const LeaderboardEntry(
      id: 'me',
      name: 'Jose',
      rank: 0,
      streakDays: 60,
      totalHours: 1000,
      avatarUrl: '',
    );
  }
}
