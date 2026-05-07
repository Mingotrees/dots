import 'package:dots/src/features/homepage/domain/entities/streak_overview_entity.dart';

import '../entities/monthly_streak.dart';
import '../entities/streak_day.dart';
 
abstract class StreakRepository {
  Future<List<StreakDay>> getRecentDays({required int days});

  Future<StreakOverviewEntity> getOverview({required String userId});

  Future<void> validateStreakOnAppOpen({DateTime? now});

  Future<MonthlyStreak?> getMonth({
    required String userId,
    required String yearMonth,
  });

  Future<void> recordActiveSession({
    required String userId,
    required DateTime activeDate,
    required int focusMinutes,
  });
}