import '../../domain/entities/leaderboard_entry.dart';

class LeaderboardEntryModel extends LeaderboardEntry {
  const LeaderboardEntryModel({
    required super.id,
    required super.name,
    required super.rank,
    required super.streakDays,
    required super.totalHours,
    required super.avatarUrl,
  });

  factory LeaderboardEntryModel.fromMap(Map<String, dynamic> map) {
    return LeaderboardEntryModel(
      id: map['id'] as String,
      name: map['name'] as String,
      rank: map['rank'] as int,
      streakDays: map['streakDays'] as int,
      totalHours: map['totalHours'] as int,
      avatarUrl: map['avatarUrl'] as String? ?? '',
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'rank': rank,
      'streakDays': streakDays,
      'totalHours': totalHours,
      'avatarUrl': avatarUrl,
    };
  }

  LeaderboardEntry toEntity() => this;
}
