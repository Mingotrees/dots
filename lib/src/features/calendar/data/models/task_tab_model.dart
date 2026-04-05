import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:dots/src/features/calendar/domain/entities/task_tab.dart';

class TaskTabModel {
  const TaskTabModel({
    required this.id,
    required this.tabName,
    this.sortOrder = 0,
    this.isSystem = false,
    this.createdAt,
    this.updatedAt,
  });

  final String id;
  final String tabName;
  final int sortOrder;
  final bool isSystem;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  factory TaskTabModel.fromMap(Map<String, dynamic> map) {
    final createdTs = map['createdAt'];
    final updatedTs = map['updatedAt'];

    return TaskTabModel(
      id: (map['id'] ?? '') as String,
      tabName: ((map['tabName'] ?? map['label']) ?? '') as String,
      sortOrder: ((map['sortOrder'] ?? 0) as num).toInt(),
      isSystem: (map['isSystem'] ?? false) as bool,
      createdAt: createdTs is Timestamp ? createdTs.toDate() : null,
      updatedAt: updatedTs is Timestamp ? updatedTs.toDate() : null,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'tabName': tabName,
      'sortOrder': sortOrder,
      'isSystem': isSystem,
      'createdAt': createdAt == null ? null : Timestamp.fromDate(createdAt!),
      'updatedAt': updatedAt == null ? null : Timestamp.fromDate(updatedAt!),
    };
  }

  TaskTab toEntity() {
    return TaskTab(id: id, label: tabName, sortOrder: sortOrder);
  }
}
