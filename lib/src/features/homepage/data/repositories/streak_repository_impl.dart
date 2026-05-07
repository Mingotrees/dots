import 'package:dots/src/features/homepage/data/datasources/streak_datasource.dart';
import 'package:dots/src/features/homepage/data/models/monthly_streak_model.dart';
import 'package:dots/src/features/homepage/domain/entities/monthly_streak.dart';
import 'package:dots/src/features/homepage/domain/entities/streak_overview_entity.dart';
import '../../domain/entities/streak_day.dart';
import '../../domain/repositories/streak_repository.dart';


class StreakRepositoryImpl implements StreakRepository {
  StreakRepositoryImpl(this._datasource);

  final StreakDatasource _datasource;

  @override
  Future<List<StreakDay>> getRecentDays({required int days}) async {
    return _datasource.getRecentDays(days: days);
  }

  @override
  Future<MonthlyStreak?> getMonth({
    required String userId,
    required String yearMonth,
  }) async {
    final month = await _datasource.getMonth(userId: userId, yearMonth: yearMonth);
    return month?.toEntity();
  }

  @override
  Future<StreakOverviewEntity> getOverview({required String userId}) async {
    return _datasource.getOverview(userId: userId);
  }

  @override
  Future<void> validateStreakOnAppOpen({DateTime? now}) async {
    await _datasource.validateStreakOnAppOpen(now: now);
  }

  @override
  Future<void> recordActiveSession({
    required String userId,
    required DateTime activeDate,
    required int focusMinutes,
  }) async {
    await _datasource.recordActiveSession(
      userId: userId,
      activeDate: activeDate,
      focusMinutes: focusMinutes,
    );
  }
}

extension on MonthlyStreakModel {
  MonthlyStreak toEntity() {
    return MonthlyStreak(
      daysActive: daysActive,
      streakCount: streakCount,
      lastActiveDate: lastActiveDate,
    );
  }
}