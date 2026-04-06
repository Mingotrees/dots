import 'package:flutter/material.dart';

import '../../domain/entities/streak_day.dart';
import 'streak_panel_theme.dart';

class StreakCell extends StatefulWidget {
  final StreakDay day;
  final bool isToday;
  const StreakCell({super.key, required this.day, required this.isToday});

  @override
  State<StreakCell> createState() => _StreakCellState();
}

class _StreakCellState extends State<StreakCell> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    final color = streakPanelCellColor(widget.day.intensity);

    return MouseRegion(
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: Tooltip(
        message: widget.day.isActive
            ? '${widget.day.formattedDuration} focused'
            : 'No activity',
        preferBelow: false,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 160),
          decoration: BoxDecoration(
            color: _hovered ? color.withValues(alpha: 0.75) : color,
            borderRadius: BorderRadius.circular(streakPanelCellRadius),
            border: widget.isToday
                ? Border.all(color: streakPanelAccent, width: 1.5)
                : null,
            boxShadow: _hovered && widget.day.isActive
                ? [
                    BoxShadow(
                      color: color.withValues(alpha: 0.45),
                      blurRadius: 6,
                    )
                  ]
                : null,
          ),
        ),
      ),
    );
  }
}
