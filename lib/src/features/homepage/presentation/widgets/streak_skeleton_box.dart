import 'package:flutter/material.dart';

import 'streak_panel_theme.dart';

class StreakSkeletonBox extends StatelessWidget {
  final double width;
  final double height;
  final double opacity;

  const StreakSkeletonBox({
    super.key,
    required this.width,
    required this.height,
    required this.opacity,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: streakPanelCellEmpty.withOpacity(opacity),
        borderRadius: BorderRadius.circular(4),
      ),
    );
  }
}
