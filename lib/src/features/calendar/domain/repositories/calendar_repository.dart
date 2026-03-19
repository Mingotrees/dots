import '../entities/calendar_task.dart';

abstract class CalendarRepository {
  Future<List<CalendarTask>> getTasksForMonth({
    required int year,
    required int month,
  });

  Future<List<CalendarTask>> getTasksForDate(DateTime date);

  Future<void> upsertTask(CalendarTask task);

  Future<void> toggleTaskCompletion({
    required String taskId,
    required bool isCompleted,
  });
}