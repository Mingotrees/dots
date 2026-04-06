enum TimerCategory { deepWork, shallowWork, breakTime, exercise }

extension TimerCategoryX on TimerCategory {
  String get label {
    switch (this) {
      case TimerCategory.deepWork:    return 'Deep Work';
      case TimerCategory.shallowWork: return 'Shallow Work';
      case TimerCategory.breakTime:   return 'Break';
      case TimerCategory.exercise:    return 'Exercise';
    }
  }
}

class StreakDay {
  final DateTime date;

  /// Total focused minutes across all sessions for this day
  final int totalFocusMinutes;

  /// Minutes broken down per category
  final Map<TimerCategory, int> minutesByCategory;

  const StreakDay({
    required this.date,
    required this.totalFocusMinutes,
    required this.minutesByCategory,
  });

  bool get isActive => totalFocusMinutes > 0;

  /// 0.0 – 1.0 intensity used to drive cell shade in the grid
  double get intensity {
    if (totalFocusMinutes == 0)   return 0.0;
    if (totalFocusMinutes < 30)   return 0.25;
    if (totalFocusMinutes < 90)   return 0.55;
    if (totalFocusMinutes < 180)  return 0.80;
    return 1.0;
  }

  String get formattedDuration {
    final h = totalFocusMinutes ~/ 60;
    final m = totalFocusMinutes % 60;
    if (h == 0) return '${m}m';
    if (m == 0) return '${h}h';
    return '${h}h ${m}m';
  }
}