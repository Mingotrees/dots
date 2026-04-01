import 'package:dots/src/features/calendar/domain/entities/calendar_task.dart';
import 'package:dots/src/features/calendar/domain/repositories/calendar_repository.dart';

class CalendarRepositoryImpl implements CalendarRepository {
  CalendarRepositoryImpl({List<CalendarTask>? seedTasks})
    : _tasks = List.of(seedTasks ?? _defaultSeedTasks());

  final List<CalendarTask> _tasks;

  static List<CalendarTask> _defaultSeedTasks() {
    return [
      CalendarTask(
        id: 't-2026-01-15-1',
        title: 'Push my Code to Github',
        subtitle: 'Sunday April 30, 2026',
        dateKey: CalendarTask.dateKeyFromDate(DateTime(2026, 1, 15)),
        createdAt: DateTime(2026, 1, 15, 9, 0),
      ),
      CalendarTask(
        id: 't-2026-01-15-2',
        title: 'Review merge request',
        subtitle: 'Sunday April 30, 2026',
        dateKey: CalendarTask.dateKeyFromDate(DateTime(2026, 1, 15)),
        createdAt: DateTime(2026, 1, 15, 11, 0),
      ),
      CalendarTask(
        id: 't-2026-01-20-1',
        title: 'Write unit tests',
        subtitle: 'Tuesday January 20, 2026',
        dateKey: CalendarTask.dateKeyFromDate(DateTime(2026, 1, 20)),
        createdAt: DateTime(2026, 1, 20, 8, 30),
      ),
      CalendarTask(
        id: 't-2026-01-30-1',
        title: 'Release candidate build',
        subtitle: 'Friday January 30, 2026',
        dateKey: CalendarTask.dateKeyFromDate(DateTime(2026, 1, 30)),
        createdAt: DateTime(2026, 1, 30, 17, 0),
      ),
    ];
  }

  @override
  Future<List<CalendarTask>> getTasksForMonth({
    required int year,
    required int month,
  }) async {
    final monthKey = '${year.toString().padLeft(4, '0')}-${month.toString().padLeft(2, '0')}';
    final matches = _tasks.where((task) => task.dateKey.startsWith(monthKey)).toList()
      ..sort((a, b) {
        final byDate = a.dateKey.compareTo(b.dateKey);
        if (byDate != 0) return byDate;
        return a.createdAt.compareTo(b.createdAt);
      });
    return matches;
  }

  @override
  Future<List<CalendarTask>> getTasksForDate(DateTime date) async {
    final key = CalendarTask.dateKeyFromDate(date);
    final matches = _tasks.where((task) => task.dateKey == key).toList()
      ..sort((a, b) => a.createdAt.compareTo(b.createdAt));
    return matches;
  }

  @override
  Future<void> upsertTask(CalendarTask task) async {
    final idx = _tasks.indexWhere((t) => t.id == task.id);
    if (idx >= 0) {
      _tasks[idx] = task;
    } else {
      _tasks.add(task);
    }
  }

  @override
  Future<void> toggleTaskCompletion({
    required String taskId,
    required bool isCompleted,
  }) async {
    final idx = _tasks.indexWhere((t) => t.id == taskId);
    if (idx < 0) return;

    _tasks[idx] = _tasks[idx].copyWith(isCompleted: isCompleted);
  }
}