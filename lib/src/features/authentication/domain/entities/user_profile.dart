class UserProfileEntity {
  final String uid;
  final String username;
  final String email;
  final String profilePic;
  final DateTime? createdAt;
  final num totalProductiveHours;
  final int currentStreak;
  final int longestStreak;
  final int friendsCount;

  UserProfileEntity({
    required this.uid,
    required this.username,
    required this.email,
    required this.profilePic,
    required this.createdAt,
    required this.totalProductiveHours,
    required this.currentStreak,
    required this.longestStreak,
    required this.friendsCount,
  });
}
