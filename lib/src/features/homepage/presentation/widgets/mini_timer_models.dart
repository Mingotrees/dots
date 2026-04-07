import 'package:dots/src/features/homepage/domain/entities/timer_entity.dart';
import 'package:flutter/material.dart';

class HomepageTimerItem {
  const HomepageTimerItem({
    required this.id,
    required this.name,
    required this.durationSeconds,
    required this.color,
    required this.isDefault,
  });

  factory HomepageTimerItem.fromEntity(TimerEntity timer) {
    return HomepageTimerItem(
      id: timer.id,
      name: timer.title,
      durationSeconds: timer.durationSeconds,
      color: Color(timer.colorHex),
      isDefault: timer.isDefault,
    );
  }

  final String id;
  final String name;
  final int durationSeconds;
  final Color color;
  final bool isDefault;
}

class AddTimerFormResult {
  const AddTimerFormResult({
    required this.name,
    required this.durationSeconds,
    required this.color,
  });

  final String name;
  final int durationSeconds;
  final Color color;
}
