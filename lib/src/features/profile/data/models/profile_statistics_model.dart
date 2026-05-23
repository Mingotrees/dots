import '../../domain/entities/profile_statistics.dart';

class ProfileStatisticsModel extends ProfileStatistics {
  const ProfileStatisticsModel({
    required super.totalActivities,
    required super.totalFriends,
    required super.totalStudyTimeMinutes,
    required super.currentStreak,
    required super.longestStreak,
    required super.completedSessions,
  });

  factory ProfileStatisticsModel.fromMap(Map<String, dynamic> data) {
    return ProfileStatisticsModel(
      totalActivities: data['totalActivities'] ?? 0,
      totalFriends: data['totalFriends'] ?? 0,
      totalStudyTimeMinutes: data['totalStudyTimeMinutes'] ?? 0,
      currentStreak: data['currentStreak'] ?? 0,
      longestStreak: data['longestStreak'] ?? 0,
      completedSessions: data['completedSessions'] ?? 0,
    );
  }
}
