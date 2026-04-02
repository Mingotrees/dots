import '../entities/calendar_task.dart';
import '../repositories/calendar_repository.dart';

class GetTasksForMonth {
  final CalendarRepository _repository;

  const GetTasksForMonth(this._repository);

  Future<List<CalendarTask>> call({
    required int year,
    required int month,
  }) {
    return _repository.getTasksForMonth(year: year, month: month);
  }
}