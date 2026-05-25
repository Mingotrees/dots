import 'package:dots/src/common_widgets/common_widgets.dart';
import 'package:dots/src/features/socials/presentation/presentation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
<<<<<<< HEAD


import '../widgets/socials_empty_view.dart';
import '../widgets/socials_loaded_view.dart';
=======
import 'package:gap/gap.dart';
import 'package:skeletonizer/skeletonizer.dart';
>>>>>>> feat/add-ui-animation

class SocialsPage extends StatelessWidget {
  const SocialsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => SocialsBloc(
        getLeaderboard: context.read<GetLeaderboard>(),
        getCurrentUserRank: context.read<GetCurrentUserRank>(),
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
                if (state.friendsCount == 0) {
                  return const SocialsEmptyView();
                }

                return SocialsLoadedView(
                  leaderboard: state.leaderboard,
                  currentUser: state.currentUser,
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
