
import 'package:dots/src/features/homepage/presentation/pages/home_page.dart';
import 'package:dots/src/features/profile/profile_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:async/async.dart';
import 'package:dots/src/features/authentication/authentication.dart';
import 'package:dots/src/features/onboarding/onboarding.dart';
import 'package:dots/src/utils/go_router_refresh.dart';
import 'package:dots/src/features/timer/timer.dart';
import 'package:dots/src/features/timer/bloc/timer_bloc.dart';

class AppRouter {
  final AuthBloc authBloc;
  final OnboardingBloc onboardingBloc;
   

  AppRouter(this.authBloc, this.onboardingBloc);

  late final GoRouter router = GoRouter(
    refreshListenable: GoRouterRefreshStream(
      StreamGroup.merge([authBloc.stream, onboardingBloc.stream]),
    ),

    // redirect: (context, state){
      // //auth 
      // final authState = authBloc.state;
      // final isAuthenticated = authState is AuthAuthenticated;
      // final isGoingToLogin = state.matchedLocation == '/login';
      // final isGoingToSignup = state.matchedLocation == '/signup'; // Add this
      
      // final onboardingState = onboardingBloc.state;
      // final isOnboardingComplete = onboardingState is OnboardingComplete;
      // final isOnOnboarding = state.matchedLocation == '/onboarding';

      // //onboarding - redirect to onboarding if not complete
      // if (!isOnboardingComplete && !isOnOnboarding){
      //   return '/onboarding';
      // }

      // // If onboarding complete but not authenticated, allow login and signup pages
      // if (isOnboardingComplete && !isAuthenticated && !isGoingToLogin && !isGoingToSignup){
      //   return '/login';
      // }

      // // If authenticated, redirect to home from login/signup/onboarding
      // if (isAuthenticated && (isGoingToLogin || isGoingToSignup || isOnOnboarding)){
      //   return '/';
      // }

      // return null;
    // },

    routes: [
      GoRoute(
        //Currently the timer, change this later to homepage KUNG NAA NA 
        path: '/',
        // builder: (context, state) => BlocProvider(
        //   create: (_) => TimerBloc(),
        //   child: const TimerMenu(),
        // ),
        builder : (context, state) => const ProfilePage(),
      ),
      GoRoute(
        path: '/onboarding',
        builder: (context, state) => const TimerEdit(), 
      ),
      GoRoute(
        path: '/login',
        builder: (context, state) => const LoginPage(), 
      ),
      GoRoute(
        path: '/signup',
        builder: (context, state) => const SignUpPage(), 
      ),
    ],

    errorBuilder: (context, state) => Scaffold(
      body: Center(child: Text('Page not found: ${state.uri}')),
    ),
  );
}