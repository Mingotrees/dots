import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:dots/src/common_widgets/common_widgets.dart';
import 'package:dots/src/features/homepage/homepage.dart';
import 'package:dots/src/features/homepage/domain/repositories/streak_repository.dart';
import 'package:dots/src/features/homepage/domain/usecases/get_streak_summary.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) =>
          HomePageBloc(GetStreakSummary(context.read<StreakRepository>()))
            ..add(LoadStreakSummary()),
      child: Scaffold(
        body: AppGradientBackground(
          backgroundType: 1,
          child: SafeArea(
            child: ListView(

              padding: const EdgeInsets.fromLTRB(15, 20, 15, 110),
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Logo(height: 70, width: 70),
                  ],
                ),
                const SizedBox(height: 28),
                Center(child: MiniTimerContainer(),),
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
                const SizedBox(height: 28),
                const StreakPanel(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

