class ProfileStatistics {
  final int totalActivities;
  final int totalFriends;
  final int totalStudyTimeMinutes;
  final int currentStreak;
  final int longestStreak;
  final int completedSessions;

  const ProfileStatistics({
    required this.totalActivities,
    required this.totalFriends,
    required this.totalStudyTimeMinutes,
    required this.currentStreak,
    required this.longestStreak,
    required this.completedSessions,
  });

  factory ProfileStatistics.empty() {
    return const ProfileStatistics(
      totalActivities: 0,
      totalFriends: 0,
      totalStudyTimeMinutes: 0,
      currentStreak: 0,
      longestStreak: 0,
      completedSessions: 0,
    );
  }
}
