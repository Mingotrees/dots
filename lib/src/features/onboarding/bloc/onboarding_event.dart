import 'package:equatable/equatable.dart';

abstract class OnboardingEvent extends Equatable {
  const OnboardingEvent();

  @override
  List<Object?> get props => [];
}

/// Check whether onboarding was already completed (on app startup).
class OnboardingCheckRequested extends OnboardingEvent {
  const OnboardingCheckRequested();
}

/// Move to the next onboarding page.
class OnboardingNextPressed extends OnboardingEvent {
  const OnboardingNextPressed();
}

/// Move to the previous onboarding page.
class OnboardingBackPressed extends OnboardingEvent {
  const OnboardingBackPressed();
}

/// Mark onboarding as complete (last page finished).
class OnboardingCompleteRequested extends OnboardingEvent {
  const OnboardingCompleteRequested();
}
