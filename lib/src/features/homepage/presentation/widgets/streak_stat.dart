import 'package:flutter/material.dart';

import 'streak_panel_theme.dart';

class StreakStat extends StatelessWidget {
  final String label;
  final String? icon;
  const StreakStat({super.key, required this.label, this.icon});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (icon != null) ...[
          Text(icon!, style: const TextStyle(fontSize: 11)),
          const SizedBox(width: 4),
        ],
        Text(
          label,
          style: const TextStyle(
            color: streakPanelTextMuted,
            fontSize: 11,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }
}
