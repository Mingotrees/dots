import 'package:dots/src/common_widgets/common_widgets.dart';
import 'package:dots/src/features/socials/presentation/presentation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:dots/src/features/socials/domain/usecases/get_current_user_rank.dart';
import 'package:dots/src/features/socials/domain/usecases/get_leaderboard.dart';
import 'package:dots/src/features/socials/presentation/bloc/socials_bloc.dart';
import 'package:dots/src/features/socials/presentation/bloc/socials_event.dart';
import 'package:dots/src/features/socials/presentation/bloc/socials_state.dart';

import '../widgets/socials_empty_view.dart';
import '../widgets/socials_loaded_view.dart';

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
                if (state.friendsCount == 0) {
                  return const SocialsEmptyView();
                }

                return SocialsLoadedView(
                  leaderboard: state.leaderboard,
                  currentUser: state.currentUser,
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
