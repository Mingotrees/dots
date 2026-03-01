import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'timer_event.dart';
import 'timer_state.dart';

class TimerBloc extends Bloc<TimerEvent, TimerState>{
  StreamSubscription<int>? _tickerSubscription;

  int _initialDuration = 1500;

  TimerBloc() : super(const TimerState(duration: 1500)) {
    on<TimerStarted>(_onStarted);
    on<TimerStopped>(_onStopped);
    on<TimerReset>(_onReset);
    on<TimerTicked>(_onTicked);
    on<TimerDurationChanged>(_onDurationChanged);
  }

  void _onStarted(TimerStarted event, Emitter<TimerState> emit){
    if (state.status == TimerStatus.running) return;
    emit(state.copyWith(status: TimerStatus.running));
    _tickerSubscription?.cancel();
    final int start = state.duration;
    _tickerSubscription = Stream.periodic(const Duration(seconds: 1), (tick) => start - tick - 1)
        .takeWhile((d) => d >= 0)
        .listen((duration) => add(TimerTicked(duration)));
  }

  void _onStopped(TimerStopped event, Emitter<TimerState> emit){
    if(state.status == TimerStatus.running){
      _tickerSubscription?.pause();
      emit(state.copyWith(status: TimerStatus.paused));
    }
  }

  void _onReset(TimerReset event, Emitter<TimerState> emit){
    _tickerSubscription?.cancel();
    emit(state.copyWith(duration: _initialDuration, status: TimerStatus.initial));
  }

  void _onTicked(TimerTicked event, Emitter<TimerState> emit){
    emit(
      event.duration > 0
        ? state.copyWith(duration: event.duration)
        : state.copyWith(duration: 0, status: TimerStatus.completed)
    );
  }

  void _onDurationChanged(TimerDurationChanged event, Emitter<TimerState> emit){
    _initialDuration = event.duration;
    _tickerSubscription?.cancel();
    emit(state.copyWith(duration: event.duration, status: TimerStatus.initial));
  }

  @override
  Future<void> close(){
    _tickerSubscription?.cancel();
    return super.close();
  }
}