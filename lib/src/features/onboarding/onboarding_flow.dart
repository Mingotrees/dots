import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'bloc/onboarding_bloc.dart';
import 'bloc/onboarding_event.dart';
import 'bloc/onboarding_state.dart';
import 'onboarding_logo.dart';
import 'onboarding_rome.dart';
import 'onboarding_ftimers.dart';
import 'onboarding_streaks.dart';

/// Full-screen onboarding flow driven by [OnboardingBloc].
///
/// Pages: Logo → Rome → Focus Timers → Streaks
///
/// The parent widget should listen for [OnboardingComplete] to
/// transition to the authentication screen.
class OnboardingFlow extends StatefulWidget {
  const OnboardingFlow({super.key});

  @override
  State<OnboardingFlow> createState() => _OnboardingFlowState();
}

class _OnboardingFlowState extends State<OnboardingFlow> {
  final PageController _pageController = PageController();

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _animateToPage(int page) {
    _pageController.animateToPage(
      page,
      duration: const Duration(milliseconds: 400),
      curve: Curves.easeInOut,
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<OnboardingBloc, OnboardingState>(
      listener: (context, state) {
        if (state is OnboardingInProgress) {
          _animateToPage(state.pageIndex);
        }
      },
      child: Scaffold(
        body: PageView(
          controller: _pageController,
          physics: const NeverScrollableScrollPhysics(),
          children: [
            // Page 0
            const OnboardingLogo(),
            // Page 1
            const OnboardingRome(),
            // Page 2
            const OnboardingFtimers(),
            // Page 3
            const OnboardingStreaks(),
          ],
        ),
      ),
    );
  }
}
