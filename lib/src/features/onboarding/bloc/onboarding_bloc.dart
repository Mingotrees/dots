import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'onboarding_event.dart';
import 'onboarding_state.dart';

const String _kOnboardingCompleteKey = 'onboarding_complete';

class OnboardingBloc extends Bloc<OnboardingEvent, OnboardingState> {
  OnboardingBloc() : super(const OnboardingInitial()) {
    on<OnboardingCheckRequested>(_onCheckRequested);
    on<OnboardingNextPressed>(_onNextPressed);
    on<OnboardingBackPressed>(_onBackPressed);
    on<OnboardingCompleteRequested>(_onCompleteRequested);
  }

  Future<void> _onCheckRequested(
    OnboardingCheckRequested event,
    Emitter<OnboardingState> emit,
  ) async {
    final prefs = await SharedPreferences.getInstance();
    final complete = prefs.getBool(_kOnboardingCompleteKey) ?? false;

    if (complete) {
      emit(const OnboardingComplete());
    } else {
      emit(const OnboardingInProgress(pageIndex: 0));
    }
  }

  void _onNextPressed(
    OnboardingNextPressed event,
    Emitter<OnboardingState> emit,
  ) {
    final currentState = state;
    if (currentState is OnboardingInProgress) {
      final next = currentState.pageIndex + 1;
      if (next < OnboardingInProgress.totalPages) {
        emit(OnboardingInProgress(pageIndex: next));
      }
    }
  }

  void _onBackPressed(
    OnboardingBackPressed event,
    Emitter<OnboardingState> emit,
  ) {
    final currentState = state;
    if (currentState is OnboardingInProgress && currentState.pageIndex > 0) {
      emit(OnboardingInProgress(pageIndex: currentState.pageIndex - 1));
    }
  }

  Future<void> _onCompleteRequested(
    OnboardingCompleteRequested event,
    Emitter<OnboardingState> emit,
  ) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_kOnboardingCompleteKey, true);
    emit(const OnboardingComplete());
  }
}
