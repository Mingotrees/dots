import 'package:cloud_firestore/cloud_firestore.dart';

class MonthlyStreakModel {
  final int daysActive;
  final int streakCount;
  final DateTime? lastActiveDate;


  const MonthlyStreakModel({
    required this.daysActive,
    required this.streakCount,
    required this.lastActiveDate
  });

  factory MonthlyStreakModel.fromMap(Map<String, dynamic> map){
    final ts = map['lastActiveDate'];
    return MonthlyStreakModel(
      daysActive: ((map['daysActive'] ?? 0) as num).toInt(), 
      streakCount: ((map['streakCount'] ?? 0) as num).toInt(), 
      lastActiveDate: ts is Timestamp ? ts.toDate() : null,
    );
  }

  Map<String, dynamic> toMap(){
    return{
      'daysActive': daysActive,
      'streakCount': streakCount,
      'lastActiveDate':
        lastActiveDate == null ? null : Timestamp.fromDate(lastActiveDate!)
    };
  }

}