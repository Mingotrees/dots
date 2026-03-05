enum TimerStatus {initial, running, paused, completed}

class TimerState {
  final int duration;
  final TimerStatus status;

  const TimerState({
    required this.duration,
    this.status = TimerStatus.initial,
  });

  TimerState copyWith({
    int? duration,
    TimerStatus? status,

  }) {
    return TimerState(
      duration: duration ?? this.duration,
      status: status ?? this.status,
    );
  }
}