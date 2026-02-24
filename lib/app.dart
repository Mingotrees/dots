import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:dots/src/routing/app_router.dart';
import 'package:dots/src/features/authentication/authentication.dart';
import 'package:dots/src/features/onboarding/onboarding.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final authBloc = context.read<AuthBloc>();
    final onboardingBloc = context.read<OnboardingBloc>();
    final appRouter = AppRouter(authBloc, onboardingBloc);

    return MaterialApp.router(
      routerConfig: appRouter.router,
      title: 'Dots',
      debugShowCheckedModeBanner: false,
    );
  }
}