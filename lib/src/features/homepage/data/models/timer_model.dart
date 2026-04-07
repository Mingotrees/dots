// import 'package:dots/src/features/homepage/domain/entities/timer_entity.dart';

// class TimerModel extends TimerEntity {
//   TimerModel({
//     required super.id, 
//     required super.title, 
//     required super.durationSeconds, 
//     required super.colorHex, 
//     required super.isDefault, 
//     required super.createdAt, 
//     required super.updatedAt
//   });

//   factory TimerModel.fromMap(Map<String, dynamic> map){
//     final createTs = map['lastActiveDate'];
//     final updTs = map['updatedAt'];

//     return TimerModel(
//       id: (map['id'] ?? '') as String, 
//       title: (map['title'] ?? '') as String, 
//       durationSeconds: ((map['durationSeconds']) ?? 0).toInt(), 
//       colorHex: (map['colorHErx']), 
//       isDefault: isDefault, 
//       createdAt: createdAt, 
//       updatedAt: updatedAt)
//   }
  
// }