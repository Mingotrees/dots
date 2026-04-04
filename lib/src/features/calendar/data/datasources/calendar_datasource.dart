import 'package:dots/src/features/calendar/data/models/calendar_task_model.dart';
import 'package:dots/src/features/calendar/data/models/task_tab_model.dart';

abstract class CalendarDatasource {
  Future<List<CalendarTaskModel>> getTasksForMonth({
    required int year,
    required int month,
  });

  Future<List<CalendarTaskModel>> getTasksForDate({
    required DateTime date,
    String? tabId,
    bool includeCompleted = true,
  });

  Future<void> upsertTask(CalendarTaskModel task);
  Future<void> deleteTask(String taskId);

  Future<void> setTaskCompletion({
    required String taskId,
    required bool isCompleted,
  });

  Future<List<TaskTabModel>> getTabs();
  Future<void> createTab(TaskTabModel tab);
  Future<void> deleteTab(String tabId);

  Future<void> renameTab({required String fromTabId, required String toTabId});

  Future<void> moveTasksToTab({
    required String fromTabId,
    required String toTabId,
  });
}
