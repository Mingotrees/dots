import 'package:dots/src/features/calendar/domain/entities/calendar_task.dart';
import 'package:equatable/equatable.dart';

enum CalendarStatus { initial, loading, success, failure }

class CalendarState extends Equatable {
  final CalendarStatus status;
  final DateTime displayedMonth;
  final DateTime selectedDate;
  final List<CalendarTask> monthTasks;
  final String? errorMessage;

  const CalendarState({
    required this.status,
    required this.displayedMonth,
    required this.selectedDate,
    required this.monthTasks,
    this.errorMessage,
  });

  factory CalendarState.initial() {
    final initialDate = DateTime(2026, 1, 15);
    return CalendarState(
      status: CalendarStatus.initial,
      displayedMonth: DateTime(2026, 1, 1),
      selectedDate: initialDate,
      monthTasks: [],
    );
  }

  List<CalendarTask> get selectedTasks {
    final key = CalendarTask.dateKeyFromDate(selectedDate);
    final matches = monthTasks.where((task) => task.dateKey == key).toList()
      ..sort((a, b) => a.createdAt.compareTo(b.createdAt));
    return matches;
  }

  Set<String> get taskDateKeys => monthTasks.map((task) => task.dateKey).toSet();

  CalendarState copyWith({
    CalendarStatus? status,
    DateTime? displayedMonth,
    DateTime? selectedDate,
    List<CalendarTask>? monthTasks,
    String? errorMessage,
  }) {
    return CalendarState(
      status: status ?? this.status,
      displayedMonth: displayedMonth ?? this.displayedMonth,
      selectedDate: selectedDate ?? this.selectedDate,
      monthTasks: monthTasks ?? this.monthTasks,
      errorMessage: errorMessage,
    );
  }

  @override
  List<Object?> get props => [status, displayedMonth, selectedDate, monthTasks, errorMessage];
}