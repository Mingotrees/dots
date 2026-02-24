import 'package:equatable/equatable.dart';

abstract class OnboardingState extends Equatable {
  const OnboardingState();

  @override
  List<Object?> get props => [];
}

/// Initial state while checking shared preferences.
class OnboardingInitial extends OnboardingState {
  const OnboardingInitial();
}

/// Onboarding is in progress — the user is on page [pageIndex].
class OnboardingInProgress extends OnboardingState {
  final int pageIndex;

  const OnboardingInProgress({this.pageIndex = 0});

  /// Total number of onboarding pages.
  static const int totalPages = 4;

  @override
  List<Object?> get props => [pageIndex];
}

/// Onboarding is complete — the app should show authentication.
class OnboardingComplete extends OnboardingState {
  const OnboardingComplete();
}
