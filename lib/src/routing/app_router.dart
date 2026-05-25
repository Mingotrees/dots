import 'package:dots/src/features/features.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:async/async.dart';
import 'package:dots/src/utils/go_router_refresh.dart';
import 'package:dots/src/common_widgets/common_widgets.dart';

class AppRouter {
  static final ValueNotifier<bool> showNavbar = ValueNotifier(true);
  final AuthBloc authBloc;
  final OnboardingBloc onboardingBloc;

  AppRouter(this.authBloc, this.onboardingBloc);

  late final GoRouter router = GoRouter(
    refreshListenable: GoRouterRefreshStream(
      StreamGroup.merge([authBloc.stream, onboardingBloc.stream]),
    ),

    redirect: (context, state) {
      // auth
      final authState = authBloc.state;
      final isAuthenticated = authState is AuthAuthenticated;
      final isGoingToLogin = state.matchedLocation == '/login';
      final isGoingToSignup = state.matchedLocation == '/signup';
      final isGoingToForgotPassword =
          state.matchedLocation == '/forgot-password';
      final isGoingtoResetPassword = state.matchedLocation == '/reset-password';

      final onboardingState = onboardingBloc.state;
      final isOnboardingComplete = onboardingState is OnboardingComplete;
      final isOnOnboarding = state.matchedLocation == '/onboarding';

      // onboarding - redirect to onboarding if not complete
      if (!isOnboardingComplete && !isOnOnboarding) {
        return '/onboarding';
      }

      // If onboarding complete but not authenticated, allow login and signup pages
      if (isOnboardingComplete &&
          !isAuthenticated &&
          !isGoingToLogin &&
          !isGoingToSignup &&
          !isGoingToForgotPassword &&
          !isGoingtoResetPassword) {
        return '/login';
      }

      // If authenticated, redirect to home from login/signup/onboarding
      if (isAuthenticated &&
          (isGoingToLogin ||
              isGoingToSignup ||
              isOnOnboarding ||
              isGoingToForgotPassword ||
              isGoingtoResetPassword)) {
        return '/';
      }

      return null;
    },
    routes: [
      ShellRoute(
        builder: (context, state, child) {
          return Stack(
            children: [
              Positioned.fill(
                child: ColoredBox(
                  color: const Color(0xFF000F22),
                  child: AnimatedSwitcher(
                    duration: const Duration(milliseconds: 600),
                    switchInCurve: Curves.easeOutCubic,
                    switchOutCurve: Curves.easeInToLinear,
                    layoutBuilder: (currentChild, previousChildren) {
                      return Stack(
                        fit: StackFit.expand,
                        children: [...previousChildren, ?currentChild],
                      );
                    },
                    transitionBuilder: (widget, animation) {
                      final slide = Tween<Offset>(
                        begin: const Offset(0.06, 0),
                        end: Offset.zero,
                      ).animate(animation);
                      final fade = CurvedAnimation(
                        parent: animation,
                        curve: Curves.easeOut,
                      );
                      return FadeTransition(
                        opacity: fade,
                        child: SlideTransition(position: slide, child: widget),
                      );
                    },
                    child: KeyedSubtree(
                      key: ValueKey(state.uri.path),
                      child: child,
                    ),
                  ),
                ),
              ),
              ValueListenableBuilder(
                valueListenable: AppRouter.showNavbar,
                builder: (context, isVisible, _) {
                  if (!isVisible) return const SizedBox.shrink();
                  return const SafeArea(
                    child: Align(
                      alignment: Alignment.bottomCenter,
                      child: Padding(
                        padding: EdgeInsets.fromLTRB(30, 0, 30, 16),
                        child: Navbar(),
                      ),
                    ),
                  );
                },
              ),
            ],
          );
        },
        routes: [
          GoRoute(
            path: '/',
            pageBuilder: (context, state) =>
                NoTransitionPage(key: state.pageKey, child: const HomePage()),
          ),
          GoRoute(
            path: '/calendar',
            pageBuilder: (context, state) => NoTransitionPage(
              key: state.pageKey,
              child: const CalendarPage(),
            ),
          ),
          GoRoute(
            path: '/socials',
            pageBuilder: (context, state) => NoTransitionPage(
              key: state.pageKey,
              child: const SocialsPage(),
            ),
          ),
          GoRoute(
            path: '/profile',
            pageBuilder: (context, state) => NoTransitionPage(
              key: state.pageKey,
              child: const ProfilePage(),
            ), // replace later
          ),
          GoRoute(
            path: '/settings',
            pageBuilder: (context, state) => NoTransitionPage(
              key: state.pageKey,
              child: const SettingsPage(),
            ),
          ),
          GoRoute(
            path: '/settings/username',
            pageBuilder: (context, state) => NoTransitionPage(
              key: state.pageKey,
              child: const ChangeUsernamePage(),
            ),
          ),
        ],
      ),
      GoRoute(
        path: '/onboarding',
        builder: (context, state) => const OnboardingFlow(),
      ),
      GoRoute(path: '/login', builder: (context, state) => const LoginPage()),
      GoRoute(path: '/signup', builder: (context, state) => const SignUpPage()),
      GoRoute(
        path: '/forgot-password',
        builder: (context, state) => const ForgotPasswordPage(),
      ),
      GoRoute(
        path: '/reset-password',
        builder: (context, state) {
          final oobCode = state.uri.queryParameters['oobCode'] ?? '';
          return ResetPasswordPage(oobCode: oobCode);
        },
      ),
    ],

    errorBuilder: (context, state) =>
        Scaffold(body: Center(child: Text('Page not found: ${state.uri}'))),
  );
}
