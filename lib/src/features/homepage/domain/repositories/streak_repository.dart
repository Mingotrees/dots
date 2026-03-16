import '../entities/streak_day.dart';
 
abstract class StreakRepository {
  Future<List<StreakDay>> getRecentDays({int days = 30});
}
 