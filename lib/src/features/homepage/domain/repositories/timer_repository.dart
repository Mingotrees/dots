import 'dart:async';

import '../entities/timer_entity.dart';

abstract class TimerRepository{
    Future<List<TimerEntity>> getTimers();

    Future<void> upsertTimer(TimerEntity timer);

    Future<void> deleteTimer(String timerId);
    Future<void> setDefaultTimer(String timerId);
    Future<void> unsetDefaultTimer(String timerId);

}