import 'package:bloc/bloc.dart';
import 'dart:developer' as developer;
import 'package:bloc_concurrency/bloc_concurrency.dart';
import 'package:dots/src/features/calendar/domain/entities/calendar_task.dart';
import 'package:dots/src/features/calendar/domain/entities/task_tab.dart';
import 'package:dots/src/features/calendar/domain/usecases/create_task_tab.dart';
import 'package:dots/src/features/calendar/domain/usecases/get_tasks_for_month.dart';
import 'package:dots/src/features/calendar/domain/usecases/get_task_tabs.dart';
import 'package:dots/src/features/calendar/domain/usecases/toggle_task_completion.dart';
import 'package:dots/src/features/calendar/domain/usecases/upsert_task.dart';

import 'calendar_event.dart';
import 'calendar_state.dart';

class CalendarBloc extends Bloc<CalendarEvent, CalendarState> {
  final GetTasksForMonth _getTasksForMonth;
  final GetTaskTabs _getTaskTabs;
  final CreateTaskTab _createTaskTab;
  final ToggleTaskCompletion _toggleTaskCompletion;
  final UpsertTask _upsertTask;

  CalendarBloc({
    required GetTasksForMonth getTasksForMonth,
    required GetTaskTabs getTaskTabs,
    required CreateTaskTab createTaskTab,
    required ToggleTaskCompletion toggleTaskCompletion,
    required UpsertTask upsertTask,
  }) : _getTasksForMonth = getTasksForMonth,
       _getTaskTabs = getTaskTabs,
       _createTaskTab = createTaskTab,
       _toggleTaskCompletion = toggleTaskCompletion,
       _upsertTask = upsertTask,
       super(CalendarState.initial()) {
    on<CalendarMonthLoadRequested>(
      _onMonthLoadRequested,
      transformer: sequential(),
    );
    on<CalendarDateSelected>(_onDateSelected, transformer: sequential());
    on<CalendarTaskCompletionToggled>(
      _onTaskCompletionToggled,
      transformer: sequential(),
    );
    on<CalendarTaskAddRequested>(
      _onTaskAddRequested,
      transformer: sequential(),
    );
    on<CalendarTabSelected>(_onTabSelected, transformer: sequential());
    on<CalendarTabCreateRequested>(
      _onTabCreateRequested,
      transformer: sequential(),
    );
  }

  DateTime _dateOnly(DateTime value) =>
      DateTime(value.year, value.month, value.day);

  static const _weekdays = [
    'Monday',
    'Tuesday',
    'Wednesday',
    'Thursday',
    'Friday',
    'Saturday',
    'Sunday',
  ];

  static const _months = [
    'January',
    'February',
    'March',
    'April',
    'May',
    'June',
    'July',
    'August',
    'September',
    'October',
    'November',
    'December',
  ];

  String _defaultSubtitle(DateTime date) {
    final weekday = _weekdays[date.weekday - 1];
    final month = _months[date.month - 1];
    return '$weekday $month ${date.day}, ${date.year}';
  }

  List<TaskTab> _withSystemTabs(List<TaskTab> remoteTabs) {
    final merged = <TaskTab>[
      const TaskTab(id: 'all', label: 'All', sortOrder: -2),
      const TaskTab(id: 'completed', label: 'Completed', sortOrder: -1),
      ...remoteTabs.where((tab) => tab.id != 'all' && tab.id != 'completed'),
    ];
    return merged;
  }

  String _nextSelectedTab({
    required String current,
    required List<TaskTab> available,
  }) {
    final exists = available.any((tab) => tab.id == current);
    return exists ? current : 'all';
  }

  Future<void> _onMonthLoadRequested(
    CalendarMonthLoadRequested event,
    Emitter<CalendarState> emit,
  ) async {
    final month = DateTime(
      event.displayedMonth.year,
      event.displayedMonth.month,
      1,
    );
    final selected = _dateOnly(event.selectedDate ?? state.selectedDate);

    emit(
      state.copyWith(
        status: CalendarStatus.loading,
        displayedMonth: month,
        selectedDate: selected,
        errorMessage: null,
      ),
    );

    try {
      final tasks = await _getTasksForMonth(
        year: month.year,
        month: month.month,
      );

      List<TaskTab> tabs;
      try {
        final remoteTabs = await _getTaskTabs();
        tabs = _withSystemTabs(remoteTabs);
      } catch (error, stackTrace) {
        developer.log(
          'Failed to load tabs, using defaults',
          name: 'CalendarBloc',
          error: error,
          stackTrace: stackTrace,
        );
        tabs = _withSystemTabs(const []);
      }

      final selectedTabId = _nextSelectedTab(
        current: state.selectedTabId,
        available: tabs,
      );
      emit(
        state.copyWith(
          status: CalendarStatus.success,
          displayedMonth: month,
          selectedDate: selected,
          monthTasks: tasks,
          tabs: tabs,
          selectedTabId: selectedTabId,
          errorMessage: null,
        ),
      );
    } catch (error, stackTrace) {
      developer.log(
        'Failed to load calendar data',
        name: 'CalendarBloc',
        error: error,
        stackTrace: stackTrace,
      );
      emit(
        state.copyWith(
          status: CalendarStatus.failure,
          errorMessage: 'Failed to load calendar data.',
        ),
      );
    }
  }

  Future<void> _onDateSelected(
    CalendarDateSelected event,
    Emitter<CalendarState> emit,
  ) async {
    final selected = _dateOnly(event.date);
    final monthChanged =
        selected.year != state.displayedMonth.year ||
        selected.month != state.displayedMonth.month;

    if (monthChanged) {
      add(
        CalendarMonthLoadRequested(
          displayedMonth: DateTime(selected.year, selected.month, 1),
          selectedDate: selected,
        ),
      );
      return;
    }

    emit(state.copyWith(selectedDate: selected));
  }

  Future<void> _onTaskCompletionToggled(
    CalendarTaskCompletionToggled event,
    Emitter<CalendarState> emit,
  ) async {
    final previousTasks = state.monthTasks;
    final updatedTasks = previousTasks
        .map(
          (task) => task.id == event.taskId
              ? task.copyWith(isCompleted: event.isCompleted)
              : task,
        )
        .toList();

    emit(
      state.copyWith(
        status: CalendarStatus.success,
        monthTasks: updatedTasks,
        errorMessage: null,
      ),
    );

    try {
      await _toggleTaskCompletion(
        taskId: event.taskId,
        isCompleted: event.isCompleted,
      );
    } catch (error, stackTrace) {
      developer.log(
        'Failed to toggle complete',
        name: 'CalendarBloc',
        error: error,
        stackTrace: stackTrace,
      );
      emit(
        state.copyWith(
          monthTasks: previousTasks,
          status: CalendarStatus.failure,
          errorMessage: 'Could not update task.',
        ),
      );
    }
  }

  Future<void> _onTaskAddRequested(
    CalendarTaskAddRequested event,
    Emitter<CalendarState> emit,
  ) async {
    final selectedDate = _dateOnly(event.date);
    final title = event.title.trim();
    final subtitle = event.subtitle.trim();
    if (title.isEmpty) return;

    final createdAt = DateTime.now();
    final dateKey = CalendarTask.dateKeyFromDate(selectedDate);
    final task = CalendarTask(
      id: 't-${createdAt.microsecondsSinceEpoch}',
      title: title,
      subtitle: subtitle.isEmpty ? _defaultSubtitle(selectedDate) : subtitle,
      dateKey: dateKey,
      tabId: event.tabId,
      createdAt: createdAt,
    );

    try {
      await _upsertTask(task);
      add(
        CalendarMonthLoadRequested(
          displayedMonth: DateTime(selectedDate.year, selectedDate.month, 1),
          selectedDate: selectedDate,
        ),
      );
    } catch (error, stackTrace) {
      developer.log(
        'Failed to add task',
        name: 'CalendarBloc',
        error: error,
        stackTrace: stackTrace,
      );
      emit(
        state.copyWith(
          status: CalendarStatus.failure,
          errorMessage: 'Could not add task.',
        ),
      );
    }
  }

  Future<void> _onTabSelected(
    CalendarTabSelected event,
    Emitter<CalendarState> emit,
  ) async {
    emit(state.copyWith(selectedTabId: event.tabId));
  }

  Future<void> _onTabCreateRequested(
    CalendarTabCreateRequested event,
    Emitter<CalendarState> emit,
  ) async {
    final label = event.label.trim();
    if (label.isEmpty) return;

    try {
      await _createTaskTab(label: label);
      final remoteTabs = await _getTaskTabs();
      final tabs = _withSystemTabs(remoteTabs);

      final createdTab = tabs.firstWhere(
        (tab) => tab.label.toLowerCase() == label.toLowerCase(),
        orElse: () => const TaskTab(id: 'all', label: 'All', sortOrder: -2),
      );

      emit(state.copyWith(tabs: tabs, selectedTabId: createdTab.id));
    } catch (error, stackTrace) {
      developer.log(
        'Failed to create task tab',
        name: 'CalendarBloc',
        error: error,
        stackTrace: stackTrace,
      );
      emit(
        state.copyWith(
          status: CalendarStatus.failure,
          errorMessage: 'Could not create task list.',
        ),
      );
    }
  }
}
