import 'package:dots/src/features/authentication/authentication.dart';
import 'package:dots/src/features/authentication/presentation/bloc/user_profile_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:dots/src/common_widgets/common_widgets.dart';
import 'package:dots/src/features/homepage/homepage.dart';
import 'package:dots/src/features/homepage/presentation/widgets/streak_panel_theme.dart';
import 'package:gap/gap.dart';
import 'package:skeletonizer/skeletonizer.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    Future<void> refreshHome() async {
      final authState = context.read<AuthBloc>().state;
      if (authState is AuthAuthenticated) {
        await context.read<UserProfileCubit>().loadProfile(authState.user.uid);
      }
      context.read<HomePageBloc>().add(LoadStreakSummary());
      await Future<void>.delayed(const Duration(milliseconds: 200));
    }

    return BlocProvider(
      create: (_) => HomePageBloc(
        context.read<GetStreakSummary>(),
        context.read<ValidateStreakOnAppOpen>(),
      )..add(LoadStreakSummary()),
      child: Scaffold(
        body: AppGradientBackground(
          backgroundType: 1,
          child: SafeArea(
            child: RefreshIndicator(
              onRefresh: refreshHome,
              child: ListView(
                physics: const AlwaysScrollableScrollPhysics(),
                padding: const EdgeInsets.fromLTRB(30, 10, 30, 110),

                children: [
                  Header(),
                  // Row(
                  //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  //   crossAxisAlignment: CrossAxisAlignment.center,

                  //   children: [Logo(height: 70, width: 70)],
                  // ),

                  const Gap(30),
                  const Text(
                    "Welcome Back!",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 28,
                      fontWeight: FontWeight.w800,
                    ),
                  ),

                  Text(
                    "What do you want to work on right now?",
                    style: TextStyle(
                      color: Colors.white.withValues(alpha: 0.75),
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                    ),
                  ),

                  const Gap(28),
                  const MiniTimerContainer(),
                  const Gap(28),

                  BlocBuilder<HomePageBloc, HomePageState>(
                    builder: (context, state) {
                      if (state is HomePageLoaded) {
                        final displayStreak =
                            state.streakSummary.currentStreak;

                        return Column(
                          children: [
                            Center(
                              child: StreakCounter(days: displayStreak),
                            ),
                            const Gap(8),
                            Center(
                              child: StreakPlanet(
                                streakDays: displayStreak,
                                width: 240,
                                height: 240,
                              ),
                            ),
                          ],
                        );
                      }
                      // Show loading skeleton
                      return Skeletonizer(
                        enabled: true,
                        child: Center(
                          child: Container(
                            width: 240,
                            height: 330,
                            decoration: BoxDecoration(
                              color: streakPanelCellEmpty.withOpacity(0.35),
                              borderRadius: BorderRadius.circular(24),
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                  const Gap(10),
                  const StreakPanel(),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
