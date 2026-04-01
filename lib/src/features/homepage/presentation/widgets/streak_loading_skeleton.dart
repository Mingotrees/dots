import 'package:flutter/material.dart';

import 'streak_panel_theme.dart';
import 'streak_skeleton_box.dart';

class StreakLoadingSkeleton extends StatefulWidget {
  const StreakLoadingSkeleton({super.key});

  @override
  State<StreakLoadingSkeleton> createState() => _StreakLoadingSkeletonState();
}

class _StreakLoadingSkeletonState extends State<StreakLoadingSkeleton>
    with SingleTickerProviderStateMixin {
  late AnimationController _ctrl;
  late Animation<double> _anim;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
    )..repeat(reverse: true);
    _anim = CurvedAnimation(parent: _ctrl, curve: Curves.easeInOut);
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _anim,
      builder: (_, __) {
        final opacity = 0.3 + 0.25 * _anim.value;
        return Row(
          children: [
            Expanded(
              child: GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: streakPanelGridColumns,
                  crossAxisSpacing: streakPanelGridSpacing,
                  mainAxisSpacing: streakPanelGridSpacing,
                ),
                itemCount: 28,
                itemBuilder: (_, __) => Container(
                  decoration: BoxDecoration(
                    color: streakPanelCellEmpty.withOpacity(opacity),
                    borderRadius: BorderRadius.circular(streakPanelCellRadius),
                  ),
                ),
              ),
            ),
            const SizedBox(width: 16),
            Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                StreakSkeletonBox(width: 28, height: 10, opacity: opacity),
                const SizedBox(height: 4),
                StreakSkeletonBox(width: 44, height: 32, opacity: opacity),
                const SizedBox(height: 12),
                StreakSkeletonBox(width: 70, height: 10, opacity: opacity),
                const SizedBox(height: 4),
                StreakSkeletonBox(width: 55, height: 10, opacity: opacity),
                const SizedBox(height: 4),
                StreakSkeletonBox(width: 80, height: 10, opacity: opacity),
              ],
            ),
          ],
        );
      },
    );
  }
}
