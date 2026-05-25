import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:dots/src/routing/app_router.dart';
import 'package:dots/src/features/authentication/authentication.dart';
import 'package:dots/src/features/onboarding/onboarding.dart';
import 'package:dots/src/features/authentication/presentation/bloc/user_profile_cubit.dart';
import 'package:skeletonizer/skeletonizer.dart';
import 'package:dots/src/features/homepage/presentation/widgets/streak_panel_theme.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final authBloc = context.read<AuthBloc>();
    final onboardingBloc = context.read<OnboardingBloc>();
    final appRouter = AppRouter(authBloc, onboardingBloc);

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
          routerConfig: appRouter.router,
          title: 'Dots',
          debugShowCheckedModeBanner: false,
        ),
      ),
    );
  }
}