import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:dots/src/features/homepage/domain/entities/streak_overview_entity.dart';

class StreakOverviewModel extends StreakOverviewEntity{
  StreakOverviewModel({
    required super.currentStreak, 
    required super.longestStreak, 
    required super.totalActiveDays, 
    required super.totalFocusMinutes,
    required super.lastActiveDate, 
    required super.updatedAt});


  factory StreakOverviewModel.fromMap(Map<String, dynamic> map) {
    final lastTs = map['lastActiveDate'];
    final updTs = map['updatedAt'];

    return StreakOverviewModel(
      currentStreak: ((map['currentStreak'] ?? 0) as num).toInt(),
      longestStreak: ((map['longestStreak'] ?? 0) as num).toInt(),
      totalActiveDays: ((map['totalActiveDays'] ?? 0) as num).toInt(),
      totalFocusMinutes: ((map['totalFocusMinutes'] ?? 0) as num).toInt(),
      lastActiveDate: lastTs is Timestamp ? lastTs.toDate() : null,
      updatedAt: updTs is Timestamp ? updTs.toDate() : null,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'currentStreak': currentStreak,
      'longestStreak': longestStreak,
      'totalActiveDays': totalActiveDays,
      'totalFocusMinutes': totalFocusMinutes,
      'lastActiveDate': lastActiveDate == null
          ? null
          : Timestamp.fromDate(lastActiveDate!),
      'updatedAt': updatedAt == null ? null : Timestamp.fromDate(updatedAt!),
    };
  }
}