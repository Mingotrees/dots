import '../entities/streak_day.dart';

class StreakSummary {
  final List<StreakDay> days;
  final int currentStreak;
  final int totalFocusMinutes;
  final Map<TimerCategory, int> totalByCategory;

  const StreakSummary({
    required this.days,
    required this.currentStreak,
    required this.totalFocusMinutes,
    required this.totalByCategory,
  });

  String get formattedTotal {
    final h = totalFocusMinutes ~/ 60;
    final m = totalFocusMinutes % 60;
    return '${h} Hrs ${m} Min';
  }

  int get activeDays => days.where((d) => d.isActive).length;
}
