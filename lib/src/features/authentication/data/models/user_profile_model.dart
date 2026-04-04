import 'package:cloud_firestore/cloud_firestore.dart';
import '../../domain/entities/user_profile.dart';

class UserProfileModel extends UserProfileEntity {
  UserProfileModel({
    required super.uid,
    required super.username,
    required super.email,
    required super.profilePic,
    required super.createdAt,
    required super.totalProductiveHours,
    required super.currentStreak,
    required super.longestStreak,
    required super.friendsCount,
  });

  factory UserProfileModel.fromEntity(UserProfileEntity entity) {
    return UserProfileModel(
      uid: entity.uid,
      username: entity.username,
      email: entity.email,
      profilePic: entity.profilePic,
      createdAt: entity.createdAt,
      totalProductiveHours: entity.totalProductiveHours,
      currentStreak: entity.currentStreak,
      longestStreak: entity.longestStreak,
      friendsCount: entity.friendsCount,
    );
  }

  factory UserProfileModel.fromMap(String uid, Map<String, dynamic> map) {
    final ts = map['createdAt'];
    return UserProfileModel(
      uid: uid,
      username: map['username'] ?? '',
      email: map['email'] ?? '',
      profilePic: map['profilePic'] ?? '',
      createdAt: ts is Timestamp ? ts.toDate() : null,
      totalProductiveHours: (map['totalProductiveHours'] ?? 0) as num,
      currentStreak: (map['currentStreak'] ?? 0) as int,
      longestStreak: (map['longestStreak'] ?? 0) as int,
      friendsCount: (map['friendsCount'] ?? 0) as int,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'username': username,
      'email': email,
      'profilePic': profilePic,
      'createdAt': createdAt == null ? null : Timestamp.fromDate(createdAt!),
      'totalProductiveHours': totalProductiveHours,
      'currentStreak': currentStreak,
      'longestStreak': longestStreak,
      'friendsCount': friendsCount,
    };
  }
}
