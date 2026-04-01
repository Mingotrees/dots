import 'package:flutter/material.dart';

import '../../domain/entities/streak_day.dart';
import 'streak_cell.dart';
import 'streak_panel_theme.dart';

class StreakGrid extends StatefulWidget {
  final List<StreakDay> days;
  final DateTime today;

  const StreakGrid({super.key, required this.days, required this.today});

  @override
  State<StreakGrid> createState() => _StreakGridState();
}

class _StreakGridState extends State<StreakGrid>
    with SingleTickerProviderStateMixin {
  late final AnimationController _ctrl;
  late final List<Animation<double>> _anims;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 850),
    );
    _anims = List.generate(widget.days.length, (i) {
      final start = (i / widget.days.length) * 0.55;
      final end = (start + 0.45).clamp(0.0, 1.0);
      return CurvedAnimation(
        parent: _ctrl,
        curve: Interval(start, end, curve: Curves.easeOut),
      );
    });
    _ctrl.forward();
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  bool _isSameDay(DateTime a, DateTime b) =>
      a.year == b.year && a.month == b.month && a.day == b.day;

  @override
  Widget build(BuildContext context) {
    final firstDay =
        widget.days.isNotEmpty ? widget.days.first.date : widget.today;
    final padCells = firstDay.weekday % streakPanelGridColumns;
    final totalCells = padCells + widget.days.length;
    final rows = (totalCells / streakPanelGridColumns).ceil();

    return LayoutBuilder(
      builder: (context, constraints) {
        final totalSpacing =
            streakPanelGridSpacing * (streakPanelGridColumns - 1);
        final cellSize =
            ((constraints.maxWidth - totalSpacing) / streakPanelGridColumns)
                .clamp(0.0, double.infinity)
                .toDouble();
        final gridHeight =
            (rows * cellSize) + ((rows - 1) * streakPanelGridSpacing);

        return SizedBox(
          height: gridHeight,
          child: GridView.builder(
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: streakPanelGridColumns,
              crossAxisSpacing: streakPanelGridSpacing,
              mainAxisSpacing: streakPanelGridSpacing,
            ),
            itemCount: totalCells,
            itemBuilder: (context, index) {
              if (index < padCells) return const SizedBox.shrink();

              final dayIndex = index - padCells;
              final day = widget.days[dayIndex];
              final isToday = _isSameDay(day.date, widget.today);
              final anim = _anims[dayIndex];

              return AnimatedBuilder(
                animation: anim,
                builder: (_, child) => Opacity(
                  opacity: anim.value,
                  child: Transform.scale(
                    scale: 0.5 + 0.5 * anim.value,
                    child: child,
                  ),
                ),
                child: StreakCell(day: day, isToday: isToday),
              );
            },
          ),
        );
      },
    );
  }
}
