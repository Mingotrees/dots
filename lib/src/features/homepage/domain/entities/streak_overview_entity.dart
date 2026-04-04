class StreakOverviewEntity {
  final int currentStreak;
  final int longestStreak;
  final int totalActiveDays;
  final int totalFocusMinutes;
  final DateTime? lastActiveDate;
  final DateTime? updatedAt;

  const StreakOverviewEntity({
    required this.currentStreak,
    required this.longestStreak,
    required this.totalActiveDays,
    required this.totalFocusMinutes,
    required this.lastActiveDate,
    required this.updatedAt,
  });
}