import '../entities/streak_day.dart';
import '../entities/streak_summary.dart';
import '../repositories/streak_repository.dart';

class GetStreakSummary {
  final StreakRepository _repository;

  const GetStreakSummary(this._repository);

  Future<StreakSummary> call({DateTime? now}) async {
    final today = now ?? DateTime.now();

    final daysSoFar = today.day;
    final daysInMonth = DateTime(today.year, today.month + 1, 0).day;

    // Data for 1st..today
    final monthToDateDays = await _repository.getRecentDays(days: daysSoFar);

    // Add today+1..end-of-month as empty placeholders
    final futureDays = List.generate(daysInMonth - daysSoFar, (i) {
      final date = DateTime(today.year, today.month, daysSoFar + i + 1);
      return StreakDay(
        date: date,
        totalFocusMinutes: 0,
        minutesByCategory: const {},
      );
    });

    final fullMonthDays = [...monthToDateDays, ...futureDays];

    // Streak must ignore future placeholders
    final sorted = [...monthToDateDays]..sort((a, b) => b.date.compareTo(a.date));
    int streak = 0;
    for (final day in sorted) {
      if (day.isActive) {
        streak++;
      } else {
        break;
      }
    }

    int totalMinutes = 0;
    final Map<TimerCategory, int> categoryTotals = {
      for (final c in TimerCategory.values) c: 0
    };
    for (final day in monthToDateDays) {
      totalMinutes += day.totalFocusMinutes;
      day.minutesByCategory.forEach((cat, mins) {
        categoryTotals[cat] = (categoryTotals[cat] ?? 0) + mins;
      });
    }

    return StreakSummary(
      days: fullMonthDays,
      currentStreak: streak,
      totalFocusMinutes: totalMinutes,
      totalByCategory: categoryTotals,
    );
  }
}