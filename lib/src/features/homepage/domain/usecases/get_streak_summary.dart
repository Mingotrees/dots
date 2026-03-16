import '../entities/streak_day.dart';
import '../entities/streak_summary.dart';
import '../repositories/streak_repository.dart';

class GetStreakSummary {
  final StreakRepository _repository;

  const GetStreakSummary(this._repository);

  Future<StreakSummary> call({int days = 28}) async {
    final recentDays = await _repository.getRecentDays(days: days);

    // Current streak: count consecutive active days backwards from today
    final sorted = [...recentDays]..sort((a, b) => b.date.compareTo(a.date));
    int streak = 0;
    for (final day in sorted) {
      if (day.isActive) {
        streak++;
      } else {
        break;
      }
    }

    // Total minutes & per-category totals
    int totalMinutes = 0;
    final Map<TimerCategory, int> categoryTotals = {
      for (final c in TimerCategory.values) c: 0
    };
    for (final day in recentDays) {
      totalMinutes += day.totalFocusMinutes;
      day.minutesByCategory.forEach((cat, mins) {
        categoryTotals[cat] = (categoryTotals[cat] ?? 0) + mins;
      });
    }

    return StreakSummary(
      days: recentDays,
      currentStreak: streak,
      totalFocusMinutes: totalMinutes,
      totalByCategory: categoryTotals,
    );
  }
}