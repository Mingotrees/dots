import 'package:dots/src/features/authentication/presentation/bloc/auth_bloc.dart';
import 'package:dots/src/features/authentication/presentation/bloc/auth_state.dart';
import 'package:dots/src/features/authentication/presentation/pages/login_page.dart';
import 'package:dots/src/features/onboarding/bloc/onboarding_bloc.dart';
import 'package:dots/src/features/onboarding/bloc/onboarding_state.dart';
import 'package:dots/src/features/onboarding/onboarding_flow.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    const String appTitle = 'dots';
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: appTitle,
      home: BlocBuilder<OnboardingBloc, OnboardingState>(
        builder: (context, onboardingState) {
          // Still loading onboarding status
          if (onboardingState is OnboardingInitial) {
            return const Scaffold(
              body: Center(child: CircularProgressIndicator()),
            );
          }

          // Onboarding not yet completed — show the flow
          if (onboardingState is OnboardingInProgress) {
            return const OnboardingFlow();
          }

          // Onboarding done → auth flow
          return BlocBuilder<AuthBloc, AuthState>(
            builder: (context, authState) {
              if (authState is AuthAuthenticated) {
                return const Scaffold(
                  body: Center(child: Text('Signed in')),
                );
              }
              return const LoginPage();
            },
          );
        },
      ),
    );
  }
}