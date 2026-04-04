import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:dots/src/features/calendar/domain/entities/calendar_task.dart';

class CalendarTaskModel {
  final String id;
  final String title;
  final String subtitle;
  final String dateKey;
  final String tabId;
  final bool isCompleted;
  final DateTime createdAt;
  final DateTime updatedAt;

  const CalendarTaskModel({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.dateKey,
    required this.tabId,
    required this.isCompleted,
    required this.createdAt,
    required this.updatedAt,
  });

  factory CalendarTaskModel.fromMap(Map<String, dynamic> map) {
    final createdTs = map['createdAt'];
    final updatedTs = map['updatedAt'];

    return CalendarTaskModel(
      id: (map['id'] ?? '') as String,
      title: (map['title'] ?? '') as String,
      subtitle: (map['subtitle'] ?? '') as String,
      dateKey: (map['dateKey'] ?? '') as String,
      tabId: (map['tabId'] ?? 'all') as String,
      isCompleted: (map['isCompleted'] ?? false) as bool,
      createdAt: createdTs is Timestamp ? createdTs.toDate() : DateTime.now(),
      updatedAt: updatedTs is Timestamp ? updatedTs.toDate() : DateTime.now(),
    );
  }

  factory CalendarTaskModel.fromEntity(CalendarTask entity) {
    final now = DateTime.now();
    return CalendarTaskModel(
      id: entity.id,
      title: entity.title,
      subtitle: entity.subtitle,
      dateKey: entity.dateKey,
      tabId: entity.tabId,
      isCompleted: entity.isCompleted,
      createdAt: entity.createdAt,
      updatedAt: now,
    );
  }

  CalendarTask toEntity() {
    return CalendarTask(
      id: id,
      title: title,
      subtitle: subtitle,
      dateKey: dateKey,
      tabId: tabId,
      isCompleted: isCompleted,
      createdAt: createdAt,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'subtitle': subtitle,
      'dateKey': dateKey,
      'tabId': tabId,
      'isCompleted': isCompleted,
      'createdAt': Timestamp.fromDate(createdAt),
      'updatedAt': Timestamp.fromDate(updatedAt),
    };
  }
}
