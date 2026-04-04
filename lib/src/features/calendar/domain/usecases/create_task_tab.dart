import 'package:dots/src/features/calendar/domain/repositories/calendar_repository.dart';

class CreateTaskTab {
  const CreateTaskTab(this._repository);

  final CalendarRepository _repository;

  Future<void> call({required String label}) {
    return _repository.createTab(label: label);
  }
}
