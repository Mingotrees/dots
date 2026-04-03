class MonthlyStreak {
  const MonthlyStreak({
    required this.daysActive,
    required this.streakCount,
    required this.lastActiveDate,
  });

  final int daysActive;
  final int streakCount;
  final DateTime? lastActiveDate;
}
