import '../entities/calendar_task.dart';
import '../entities/task_tab.dart';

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

  Future<List<TaskTab>> getTabs();

  Future<void> createTab({required String label});
}
