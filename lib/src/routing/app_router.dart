import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:dots/src/features/authentication/authentication.dart';
import 'package:dots/src/utils/go_router_refresh.dart';

class AppRouter {
  final AuthBloc authBloc;

  AppRouter(this.authBloc);

  late final GoRouter router = GoRouter(
    refreshListenable: GoRouterRefreshStream(authBloc.stream),

    redirect: (context, state){
      final authState = authBloc.state;
      final isAuthenticated = authState is AuthAuthenticated;
      final isGoingToLogin = state.matchedLocation == '/login';
    
      if (!isAuthenticated && isGoingToLogin){
        return '/login';
      }

      if (isAuthenticated && isGoingToLogin){
        return '/';
      }

      return null;
    },

    routes: [
      GoRoute(
        path: '/',
        builder: (context, state) => const LoginPage(), 
      ),

      GoRoute(
        path: '/login',
        builder: (context, state) => const LoginPage(), 
      ),

      GoRoute(
        path: '/signup',
        builder: (context, state) => SignUpPage(), 
      ),
    ],

    errorBuilder: (context, state) => Scaffold(
      body: Center(child: Text('Page not found: ${state.uri}')),
    ),
  );
}