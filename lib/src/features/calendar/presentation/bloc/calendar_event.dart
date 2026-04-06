import 'package:equatable/equatable.dart';

abstract class CalendarEvent extends Equatable {
  const CalendarEvent();

  @override
  List<Object?> get props => [];
}

class CalendarMonthLoadRequested extends CalendarEvent {
  final DateTime displayedMonth;
  final DateTime? selectedDate;

  const CalendarMonthLoadRequested({
    required this.displayedMonth,
    this.selectedDate,
  });

  @override
  List<Object?> get props => [displayedMonth, selectedDate];
}

class CalendarDateSelected extends CalendarEvent {
  final DateTime date;

  const CalendarDateSelected({required this.date});

  @override
  List<Object?> get props => [date];
}

class CalendarTaskCompletionToggled extends CalendarEvent {
  final String taskId;
  final bool isCompleted;

  const CalendarTaskCompletionToggled({
    required this.taskId,
    required this.isCompleted,
  });

  @override
  List<Object?> get props => [taskId, isCompleted];
}

class CalendarTaskAddRequested extends CalendarEvent {
  final DateTime date;
  final String title;
  final String subtitle;
  final String tabId;

  const CalendarTaskAddRequested({
    required this.date,
    required this.title,
    required this.subtitle,
    required this.tabId,
  });

  @override
  List<Object?> get props => [date, title, subtitle, tabId];
}

class CalendarTabSelected extends CalendarEvent {
  const CalendarTabSelected({required this.tabId});

  final String tabId;

  @override
  List<Object?> get props => [tabId];
}

class CalendarTabCreateRequested extends CalendarEvent {
  const CalendarTabCreateRequested({required this.label});

  final String label;

  @override
  List<Object?> get props => [label];
}
