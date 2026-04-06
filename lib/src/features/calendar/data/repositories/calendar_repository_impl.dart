import 'package:dots/src/features/calendar/data/datasources/calendar_datasource.dart';
import 'package:dots/src/features/calendar/data/models/calendar_task_model.dart';
import 'package:dots/src/features/calendar/data/models/task_tab_model.dart';
import 'package:dots/src/features/calendar/domain/entities/calendar_task.dart';
import 'package:dots/src/features/calendar/domain/entities/task_tab.dart';
import 'package:dots/src/features/calendar/domain/repositories/calendar_repository.dart';

class CalendarRepositoryImpl implements CalendarRepository {
  CalendarRepositoryImpl(this._datasource);

  final CalendarDatasource _datasource;

  static const _reservedTabIds = {'all', 'completed'};

  String _slugify(String value) {
    final lower = value.toLowerCase();
    final normalized = lower
        .replaceAll(RegExp(r'[^a-z0-9]+'), '-')
        .replaceAll(RegExp(r'^-|-$'), '');
    return normalized.isEmpty ? 'list' : normalized;
  }

  @override
  Future<List<CalendarTask>> getTasksForMonth({
    required int year,
    required int month,
  }) async {
    final models = await _datasource.getTasksForMonth(year: year, month: month);
    final matches = models.map((model) => model.toEntity()).toList()
      ..sort((a, b) {
        final byDate = a.dateKey.compareTo(b.dateKey);
        if (byDate != 0) return byDate;
        return a.createdAt.compareTo(b.createdAt);
      });
    return matches;
  }

  @override
  Future<List<CalendarTask>> getTasksForDate(DateTime date) async {
    final models = await _datasource.getTasksForDate(date: date);
    final matches = models.map((model) => model.toEntity()).toList()
      ..sort((a, b) => a.createdAt.compareTo(b.createdAt));
    return matches;
  }

  @override
  Future<void> upsertTask(CalendarTask task) async {
    await _datasource.upsertTask(CalendarTaskModel.fromEntity(task));
  }

  @override
  Future<void> toggleTaskCompletion({
    required String taskId,
    required bool isCompleted,
  }) async {
    await _datasource.setTaskCompletion(
      taskId: taskId,
      isCompleted: isCompleted,
    );
  }

  @override
  Future<List<TaskTab>> getTabs() async {
    final models = await _datasource.getTabs();
    final tabs = models.map((model) => model.toEntity()).toList()
      ..sort((a, b) => a.sortOrder.compareTo(b.sortOrder));
    return tabs;
  }

  @override
  Future<void> createTab({required String label}) async {
    final trimmed = label.trim();
    if (trimmed.isEmpty) return;

    final existing = await _datasource.getTabs();
    final existingIds = existing.map((tab) => tab.id).toSet();
    var id = _slugify(trimmed);
    var suffix = 2;

    while (_reservedTabIds.contains(id) || existingIds.contains(id)) {
      id = '${_slugify(trimmed)}-$suffix';
      suffix += 1;
    }

    final now = DateTime.now();
    await _datasource.createTab(
      TaskTabModel(
        id: id,
        label: trimmed,
        sortOrder: existing.length,
        createdAt: now,
        updatedAt: now,
      ),
    );
  }
}
