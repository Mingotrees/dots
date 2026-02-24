import 'package:dots/src/features/onboarding/bloc/onboarding_bloc.dart';
import 'package:dots/src/features/onboarding/bloc/onboarding_state.dart';
import 'package:dots/src/features/onboarding/onboarding_flow.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:dots/src/routing/app_router.dart';
import 'package:dots/src/features/authentication/authentication.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final authBloc = context.read<AuthBloc>();
    final appRouter = AppRouter(authBloc);

    return MaterialApp.router(
      routerConfig: appRouter.router,
      title: 'Dots',
      debugShowCheckedModeBanner: false,
    );
  }
}