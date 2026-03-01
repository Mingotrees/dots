sealed class TimerEvent {}

final class TimerEditRequested extends TimerEvent {}

final class TimerStarted extends TimerEvent {}

final class TimerStopped extends TimerEvent {}

final class TimerReset extends TimerEvent {}

final class TimerTicked extends TimerEvent {
  final int duration;
  TimerTicked(this.duration);
}

final class TimerDurationChanged extends TimerEvent {
  final int duration;
  TimerDurationChanged(this.duration);
}
