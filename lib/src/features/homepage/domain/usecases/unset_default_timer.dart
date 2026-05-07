import 'package:dots/src/features/homepage/domain/repositories/timer_repository.dart';

class UnsetDefaultTimer {
  const UnsetDefaultTimer(this._repository);

  final TimerRepository _repository;

  Future<void> call(String timerId) {
    return _repository.unsetDefaultTimer(timerId);
  }
}
