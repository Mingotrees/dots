import 'package:dots/src/features/homepage/data/datasources/timer_datasource.dart';
import 'package:dots/src/features/homepage/data/models/timer_model.dart';
import 'package:dots/src/features/homepage/domain/entities/timer_entity.dart';
import 'package:dots/src/features/homepage/domain/repositories/timer_repository.dart';

class TimerRepositoryImpl implements TimerRepository {
  TimerRepositoryImpl(this._datasource);

  final TimerDatasource _datasource;

  @override
  Future<void> deleteTimer(String timerId) {
    return _datasource.deleteTimer(timerId);
  }

  @override
  Future<List<TimerEntity>> getTimers() async {
    return _datasource.getTimers();
  }

  @override
  Future<void> setDefaultTimer(String timerId) {
    return _datasource.setDefaultTimer(timerId);
  }

  @override
  Future<void> unsetDefaultTimer(String timerId) {
    return _datasource.unsetDefaultTimer(timerId);
  }

  @override
  Future<void> upsertTimer(TimerEntity timer) {
    return _datasource.upsertTimer(TimerModel.fromEntity(timer));
  }
}
