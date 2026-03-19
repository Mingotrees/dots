import 'package:bloc/bloc.dart';
import 'package:dots/src/features/calendar/domain/repositories/calendar_repository.dart';
import 'package:dots/src/features/calendar/domain/usecases/get_tasks_for_month.dart';

import 'calendar_event.dart';
import 'calendar_state.dart';

class CalendarBloc extends Bloc<CalendarEvent, CalendarState> {
  final GetTasksForMonth _getTasksForMonth;
  final CalendarRepository _repository;

  CalendarBloc({
    required GetTasksForMonth getTasksForMonth,
    required CalendarRepository repository,
  }) : _getTasksForMonth = getTasksForMonth,
       _repository = repository,
       super(CalendarState.initial()) {
    on<CalendarMonthLoadRequested>(_onMonthLoadRequested);
    on<CalendarDateSelected>(_onDateSelected);
    on<CalendarTaskCompletionToggled>(_onTaskCompletionToggled);
  }

  DateTime _dateOnly(DateTime value) => DateTime(value.year, value.month, value.day);

  Future<void> _onMonthLoadRequested(
    CalendarMonthLoadRequested event,
    Emitter<CalendarState> emit,
  ) async {
    final month = DateTime(event.displayedMonth.year, event.displayedMonth.month, 1);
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
      final tasks = await _getTasksForMonth(year: month.year, month: month.month);
      emit(
        state.copyWith(
          status: CalendarStatus.success,
          displayedMonth: month,
          selectedDate: selected,
          monthTasks: tasks,
          errorMessage: null,
        ),
      );
    } catch (_) {
      emit(
        state.copyWith(
          status: CalendarStatus.failure,
          displayedMonth: month,
          selectedDate: selected,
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
        selected.year != state.displayedMonth.year || selected.month != state.displayedMonth.month;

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
    try {
      await _repository.toggleTaskCompletion(
        taskId: event.taskId,
        isCompleted: event.isCompleted,
      );

      add(
        CalendarMonthLoadRequested(
          displayedMonth: state.displayedMonth,
          selectedDate: state.selectedDate,
        ),
      );
    } catch (_) {
      emit(state.copyWith(status: CalendarStatus.failure, errorMessage: 'Could not update task.'));
    }
  }
}