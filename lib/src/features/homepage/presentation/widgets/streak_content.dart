import 'package:flutter/material.dart';

import '../../domain/entities/streak_summary.dart';
import 'streak_grid.dart';
import 'streak_info_panel.dart';

class StreakContent extends StatelessWidget {
  final StreakSummary summary;
  const StreakContent({super.key, required this.summary});

  @override
  Widget build(BuildContext context) {
    final today = DateTime.now();

    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Expanded(
          child: StreakGrid(days: summary.days, today: today),
        ),
        const SizedBox(width: 16),
        StreakInfoPanel(summary: summary, today: today),
      ],
    );
  }
}
