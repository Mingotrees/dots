import '../entities/calendar_task.dart';
import '../repositories/calendar_repository.dart';

class UpsertTask {
  const UpsertTask(this._repository);

  final CalendarRepository _repository;

  Future<void> call(CalendarTask task) {
    return _repository.upsertTask(task);
  }
}
