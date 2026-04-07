import 'package:dots/src/features/homepage/domain/repositories/timer_repository.dart';

class SetDefaultTimer {
  const SetDefaultTimer(this._repository);

  final TimerRepository _repository;

  Future<void> call(String timerId) {
    return _repository.setDefaultTimer(timerId);
  }
}
