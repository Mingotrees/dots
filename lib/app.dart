import 'dart:async';
import 'package:app_links/app_links.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:dots/src/routing/app_router.dart';
import 'package:dots/src/features/authentication/authentication.dart';
import 'package:dots/src/features/onboarding/onboarding.dart';
import 'package:dots/src/features/authentication/presentation/bloc/user_profile_cubit.dart';
import 'package:skeletonizer/skeletonizer.dart';
import 'package:dots/src/features/homepage/presentation/widgets/streak_panel_theme.dart';

class MyApp extends StatefulWidget {
  const MyApp({super.key});
  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  late final AppRouter _appRouter;
  late final AppLinks _appLinks;
  StreamSubscription<Uri>? _linkSub;
  @override
  void initState() {
    super.initState();
    final authBloc = context.read<AuthBloc>();
    final onboardingBloc = context.read<OnboardingBloc>();
    _appRouter = AppRouter(authBloc, onboardingBloc);
    _appLinks = AppLinks();
    _listenToIncomingLinks();
    _handleInitialLink();
  }

  Future<void> _handleInitialLink() async {
    try {
      final uri = await _appLinks.getInitialLink();
      _handleResetLink(uri);
    } catch (_) {}
  }

  void _listenToIncomingLinks() {
    _linkSub = _appLinks.uriLinkStream.listen(
      (uri) => _handleResetLink(uri),
      onError: (_) {},
    );
  }

  void _handleResetLink(Uri? uri) {
    if (uri == null) return;
    final mode = uri.queryParameters['mode'];
    final oobCode = uri.queryParameters['oobCode'];
    if (mode == 'resetPassword' && oobCode != null && oobCode.isNotEmpty) {
      _appRouter.router.go('/reset-password?oobCode=$oobCode');
      return;
    }
    // if link opens app without valid reset params, send user to login
    _appRouter.router.go('/login');
  }

  @override
  void dispose() {
    _linkSub?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<AuthBloc, AuthState>(
      listener: (context, state) {
        final profileCubit = context.read<UserProfileCubit>();
        if (state is AuthAuthenticated) {
          profileCubit.loadProfile(state.user.uid);
        } else if (state is AuthUnauthenticated) {
          profileCubit.clearProfile();
        }
      },
      child: SkeletonizerConfig(
        data: SkeletonizerConfigData(
          containersColor: streakPanelCellEmpty.withOpacity(0.35),
          effect: ShimmerEffect(
            baseColor: streakPanelCellEmpty.withOpacity(0.35),
            highlightColor: streakPanelCellEmpty.withOpacity(0.15),
          ),
        ),
        child: MaterialApp.router(
          routerConfig: _appRouter.router,
          title: 'Dots',
          debugShowCheckedModeBanner: false,
        ),
      ),
    );
  }
}
