import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:dots/src/common_widgets/common_widgets.dart';
import 'package:dots/src/features/homepage/homepage.dart';
import 'package:dots/src/features/homepage/data/repositories/streak_repository_impl.dart';
import 'package:dots/src/features/homepage/domain/usecases/get_streak_summary.dart';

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
            child: Stack(
              children: [
                Padding(
                  // Add extra bottom padding so content doesn't get covered by navbar
                  padding: const EdgeInsets.fromLTRB(30, 60, 30, 110),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    spacing: 40,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Logo(height: 70, width: 70),
                          NavigationSidebar(),
                        ],
                                   const SizedBox(height: 28),
                      const MiniTimerContainer(),

                      const SizedBox(height: 28),
                      Center(child: StreakCounter(days: 67)),
                      Center(
                        child: SvgPicture.asset(
                          'assets/icons/planet_angry.svg',
                          width: 220,
                          height: 220,
                          fit: BoxFit.contain,
                        ),
                      ),
                      const Expanded(child: StreakPanel()), 
                        ),
                      MiniTimerContainer(),
                      StreakPanel(),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

