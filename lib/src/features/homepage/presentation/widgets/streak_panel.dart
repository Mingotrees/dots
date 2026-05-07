// presentation/widgets/streak_panel.dart

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:skeletonizer/skeletonizer.dart';
import '../bloc/home_page_bloc.dart';
import '../bloc/home_page_state.dart';
import 'streak_content.dart';
import 'streak_panel_shell.dart';
import 'streak_panel_theme.dart';

// Entry point. HomePageBloc is already provided above this widget in the tree.
class StreakPanel extends StatelessWidget {
  const StreakPanel({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<HomePageBloc, HomePageState>(
      builder: (context, state) {
        if (state is HomePageLoading || state is HomePageInitial) {
          return StreakPanelShell(
            child: Skeletonizer(
              enabled: true,
              child: Container(
                height: 190,
                decoration: BoxDecoration(
                  color: streakPanelCellEmpty.withOpacity(0.35),
                  borderRadius: BorderRadius.circular(16),
                ),
              ),
            ),
          );
        }
        if (state is HomePageError) {
          return StreakPanelShell(
            child: Center(
              child: Text(
                'Could not load streak data',
                style: TextStyle(color: streakPanelTextMuted, fontSize: 12),
              ),
            ),
          );
        }
        if (state is HomePageLoaded) {
          return StreakPanelShell(
            child: StreakContent(summary: state.streakSummary),
          );
        }
        return const SizedBox.shrink();
      },
    );
  }
}
