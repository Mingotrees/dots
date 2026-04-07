import 'package:dots/src/features/homepage/domain/entities/timer_entity.dart';
import 'package:dots/src/features/homepage/domain/repositories/timer_repository.dart';

class GetTimers {
  const GetTimers(this._repository);

  final TimerRepository _repository;

  Future<List<TimerEntity>> call() {
    return _repository.getTimers();
  }
}
