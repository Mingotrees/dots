import 'package:equatable/equatable.dart';

class CalendarTask extends Equatable {
  final String id;
  final String title;
  final String subtitle;
  final String dateKey;
  final String tabId;
  final bool isCompleted;
  final DateTime createdAt;

  const CalendarTask({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.dateKey,
    this.tabId = 'all',
    this.isCompleted = false,
    required this.createdAt,
  });

  static String dateKeyFromDate(DateTime date) {
    final normalized = DateTime(date.year, date.month, date.day);
    final year = normalized.year.toString().padLeft(4, '0');
    final month = normalized.month.toString().padLeft(2, '0');
    final day = normalized.day.toString().padLeft(2, '0');
    return '$year-$month-$day';
  }

  bool isOnDate(DateTime date) => dateKey == dateKeyFromDate(date);

  CalendarTask copyWith({
    String? id,
    String? title,
    String? subtitle,
    String? dateKey,
    String? tabId,
    bool? isCompleted,
    DateTime? createdAt,
  }) {
    return CalendarTask(
      id: id ?? this.id,
      title: title ?? this.title,
      subtitle: subtitle ?? this.subtitle,
      dateKey: dateKey ?? this.dateKey,
      tabId: tabId ?? this.tabId,
      isCompleted: isCompleted ?? this.isCompleted,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  List<Object?> get props => [
    id,
    title,
    subtitle,
    dateKey,
    tabId,
    isCompleted,
    createdAt,
  ];
}
