import '../models/timer_model.dart';

abstract class TimerDatasource {
  Future<List<TimerModel>> getTimers();
  Future<void> deleteTimer(String timerId);
  Future<void> setDefaultTimer(String timerId); 
  Future<void> upsertTimer(TimerModel timer); 
  Future<void> unsetDefaultTimer(String timerId);
}