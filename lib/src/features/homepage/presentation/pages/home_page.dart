import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:dots/src/common_widgets/common_widgets.dart';
import 'package:dots/src/features/homepage/homepage.dart';
import 'package:dots/src/features/homepage/data/repositories/streak_repository_impl.dart';
import 'package:dots/src/features/homepage/domain/usecases/get_streak_summary.dart';
import 'package:gap/gap.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) =>
          HomePageBloc(GetStreakSummary(StreakRepositoryImpl()))
            ..add(LoadStreakSummary()),
      child: Scaffold(
        body: AppGradientBackground(
          backgroundType: 1,
          child: SafeArea(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(30, 10, 30, 110),

              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.center,

                  children: [Logo(height: 70, width: 70)],
                ),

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

                Center(child: MiniTimerContainer()),

                Center(child: StreakCounter(days: 67)),
                Center(
                  child: SvgPicture.asset(
                    'assets/icons/planet_angry.svg',
                    width: 220,
                    height: 220,
                    fit: BoxFit.contain,
                  ),
                ),
                const Gap(28),
                const StreakPanel(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
