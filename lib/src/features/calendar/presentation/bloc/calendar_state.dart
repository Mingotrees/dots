import 'package:dots/src/features/calendar/domain/entities/calendar_task.dart';
import 'package:dots/src/features/calendar/domain/entities/task_tab.dart';
import 'package:equatable/equatable.dart';

enum CalendarStatus { initial, loading, success, failure }

class CalendarState extends Equatable {
  final CalendarStatus status;
  final DateTime displayedMonth;
  final DateTime selectedDate;
  final List<CalendarTask> monthTasks;
  final List<TaskTab> tabs;
  final String selectedTabId;
  final String? errorMessage;

  const CalendarState({
    required this.status,
    required this.displayedMonth,
    required this.selectedDate,
    required this.monthTasks,
    required this.tabs,
    required this.selectedTabId,
    this.errorMessage,
  });

  factory CalendarState.initial() {
    final initialDate = DateTime(2026, 1, 15);
    return CalendarState(
      status: CalendarStatus.initial,
      displayedMonth: DateTime(2026, 1, 1),
      selectedDate: initialDate,
      monthTasks: [],
      tabs: const [
        TaskTab(id: 'all', label: 'All', sortOrder: -2),
        TaskTab(id: 'completed', label: 'Completed', sortOrder: -1),
      ],
      selectedTabId: 'all',
    );
  }

  List<CalendarTask> get selectedTasks {
    final key = CalendarTask.dateKeyFromDate(selectedDate);
    final matches = monthTasks.where((task) => task.dateKey == key).toList()
      ..sort((a, b) => a.createdAt.compareTo(b.createdAt));
    return matches;
  }

  Set<String> get taskDateKeys =>
      monthTasks.map((task) => task.dateKey).toSet();

  CalendarState copyWith({
    CalendarStatus? status,
    DateTime? displayedMonth,
    DateTime? selectedDate,
    List<CalendarTask>? monthTasks,
    List<TaskTab>? tabs,
    String? selectedTabId,
    String? errorMessage,
  }) {
    return CalendarState(
      status: status ?? this.status,
      displayedMonth: displayedMonth ?? this.displayedMonth,
      selectedDate: selectedDate ?? this.selectedDate,
      monthTasks: monthTasks ?? this.monthTasks,
      tabs: tabs ?? this.tabs,
      selectedTabId: selectedTabId ?? this.selectedTabId,
      errorMessage: errorMessage,
    );
  }

  @override
  List<Object?> get props => [
    status,
    displayedMonth,
    selectedDate,
    monthTasks,
    tabs,
    selectedTabId,
    errorMessage,
  ];
}
