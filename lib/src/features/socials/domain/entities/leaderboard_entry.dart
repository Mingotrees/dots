class LeaderboardEntry {
  final String id;
  final String name;
  final int rank;
  final int streakDays;
  final int totalHours;
  final String avatarUrl;

  const LeaderboardEntry({
    required this.id,
    required this.name,
    required this.rank,
    required this.streakDays,
    required this.totalHours,
    required this.avatarUrl,
  });
}
