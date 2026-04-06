import 'package:dots/src/common_widgets/common_widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';

//Widgets
import '../widgets/socials_header.dart';
import '../widgets/socials_podium.dart';
import '../widgets/socials_you_card.dart';
import '../widgets/socials_rank_list.dart';

import 'package:dots/src/features/socials/data/datasources/social_fake_datasource.dart'; //Change soon
import 'package:dots/src/features/socials/domain/usecases/get_leaderboard.dart';
import 'package:dots/src/features/socials/domain/usecases/get_current_user_rank.dart';
import 'package:dots/src/features/socials/presentation/bloc/socials_bloc.dart';
import 'package:dots/src/features/socials/presentation/bloc/socials_event.dart';
import 'package:dots/src/features/socials/presentation/bloc/socials_state.dart';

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
              if (state is SocialsInitial || state is SocialsLoading) {
                return const Center(child: CircularProgressIndicator());
              }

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

              return const SizedBox.shrink();
            },
          ),
        ),
      ),
    );
  }
}
