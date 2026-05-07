import 'package:dots/src/features/homepage/domain/repositories/timer_repository.dart';

class DeleteTimer {
  const DeleteTimer(this._repository);

  final TimerRepository _repository;

  Future<void> call(String timerId) {
    return _repository.deleteTimer(timerId);
  }
}
