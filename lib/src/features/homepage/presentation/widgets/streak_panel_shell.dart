import 'package:flutter/material.dart';

import 'streak_panel_theme.dart';

class StreakPanelShell extends StatelessWidget {
  final Widget child;
  const StreakPanelShell({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: streakPanelBg,
        borderRadius: BorderRadius.circular(24),
      ),
      padding: const EdgeInsets.all(18),
      child: child,
    );
  }
}
