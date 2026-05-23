import '../../domain/entities/profile_statistics.dart';

class ProfileStatisticsState {
  final bool isLoading;
  final ProfileStatistics statistics;
  final String? errorMessage;

  const ProfileStatisticsState({
    this.isLoading = false,
    this.statistics = const ProfileStatistics(
      totalActivities: 0,
      totalFriends: 0,
      totalStudyTimeMinutes: 0,
      currentStreak: 0,
      longestStreak: 0,
      completedSessions: 0,
    ),
    this.errorMessage,
  });

  ProfileStatisticsState copyWith({
    bool? isLoading,
    ProfileStatistics? statistics,
    String? errorMessage,
  }) {
    return ProfileStatisticsState(
      isLoading: isLoading ?? this.isLoading,
      statistics: statistics ?? this.statistics,
      errorMessage: errorMessage,
    );
  }
}
