import 'package:dots/src/features/homepage/domain/entities/timer_entity.dart';
import 'package:dots/src/features/homepage/domain/repositories/timer_repository.dart';

class UpsertTimer {
  const UpsertTimer(this._repository);

  final TimerRepository _repository;

  Future<void> call(TimerEntity timer) {
    return _repository.upsertTimer(timer);
  }
}
