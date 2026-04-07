import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:dots/src/features/homepage/domain/entities/timer_entity.dart';

class TimerModel extends TimerEntity {
  TimerModel({
    required super.id,
    required super.title,
    required super.durationSeconds,
    required super.colorHex,
    required super.isDefault,
    required super.createdAt,
    required super.updatedAt,
  });

  factory TimerModel.fromMap(
    Map<String, dynamic> map, {
    String? fallbackId,
  }) {
    final createdTs = map['createdAt'];
    final updatedTs = map['updatedAt'];
    final now = DateTime.now();

    return TimerModel(
      id: (map['id'] as String?)?.trim().isNotEmpty == true
          ? (map['id'] as String).trim()
          : (fallbackId ?? ''),
      title: (map['title'] ?? '') as String,
      durationSeconds: ((map['durationSeconds'] ?? 0) as num).toInt(),
      colorHex: ((map['colorHex'] ?? 0) as num).toInt(),
      isDefault: (map['isDefault'] ?? false) as bool,
      createdAt: createdTs is Timestamp ? createdTs.toDate() : now,
      updatedAt: updatedTs is Timestamp ? updatedTs.toDate() : now,
    );
  }

  factory TimerModel.fromEntity(TimerEntity entity) {
    return TimerModel(
      id: entity.id,
      title: entity.title,
      durationSeconds: entity.durationSeconds,
      colorHex: entity.colorHex,
      isDefault: entity.isDefault,
      createdAt: entity.createdAt,
      updatedAt: entity.updatedAt,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'durationSeconds': durationSeconds,
      'colorHex': colorHex,
      'isDefault': isDefault,
      'createdAt': Timestamp.fromDate(createdAt),
      'updatedAt': Timestamp.fromDate(updatedAt),
    };
  }
}