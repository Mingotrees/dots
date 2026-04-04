import 'package:dots/src/features/calendar/domain/entities/task_tab.dart';
import 'package:dots/src/features/calendar/domain/repositories/calendar_repository.dart';

class GetTaskTabs {
  const GetTaskTabs(this._repository);

  final CalendarRepository _repository;

  Future<List<TaskTab>> call() {
    return _repository.getTabs();
  }
}
