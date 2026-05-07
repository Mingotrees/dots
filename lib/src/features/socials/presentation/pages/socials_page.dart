import 'package:dots/src/common_widgets/common_widgets.dart';
import 'package:dots/src/features/socials/presentation/presentation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
import 'package:skeletonizer/skeletonizer.dart';

class SocialsPage extends StatelessWidget {
  const SocialsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final repository = SocialsRepositoryFake(); // Change to real stuff if mana

    return BlocProvider(
      create: (_) => SocialsBloc(
        getLeaderboard: GetLeaderboard(repository),
        getCurrentUserRank: GetCurrentUserRank(repository),
      )..add(const LoadSocialsData()),
      child: const SocialsPageView(),
    );
  }
}

class SocialsPageView extends StatelessWidget {
  const SocialsPageView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: AppGradientBackground(
        backgroundType: 1,
        child: SafeArea(
          child: BlocBuilder<SocialsBloc, SocialsState>(
            builder: (context, state) {
              if (state is SocialsError) {
                return Center(
                  child: Text(
                    state.message,
                    style: const TextStyle(color: Colors.white),
                  ),
                );
              }

              if (state is SocialsLoaded) {
                return ListView(
                  padding: const EdgeInsets.fromLTRB(24, 12, 24, 110),
                  children: [
                    Header(),
                    // const SocialsHeader(),
                    const Gap(26),
                    SocialsPodium(topThree: state.leaderboard.take(3).toList()),
                    const Gap(22),
                    SocialsYouCard(user: state.currentUser),
                    const Gap(26),
                    SocialsRankList(
                      entries: state.leaderboard.skip(3).toList(),
                    ),
                  ],
                );
              }

              return Skeletonizer(
                enabled: true,
                child: ListView(
                  padding: const EdgeInsets.fromLTRB(24, 12, 24, 110),
                  children: [
                    Header(),
                    const Gap(26),
                    Container(
                      height: 520,
                      decoration: BoxDecoration(
                        color: const Color(0xff000F22),
                        borderRadius: BorderRadius.circular(24),
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
