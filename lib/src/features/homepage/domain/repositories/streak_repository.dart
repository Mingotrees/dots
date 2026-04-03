import 'package:dots/src/features/homepage/data/models/monthly_streak_model.dart';
import 'package:dots/src/features/homepage/domain/entities/streak_overview_entity.dart';

import '../entities/streak_day.dart';
 
abstract class StreakRepository {
  Future<List<StreakDay>> getRecentDays({required int days});

  Future<StreakOverviewEntity> getOverview({required String userId});

  Future<MonthlyStreakModel?> getMonth({
    required String userId,
    required String yearMonth,
  });

  Future<void> recordActiveSession({
    required String userId,
    required DateTime activeDate,
    required int focusMinutes,
  });
}