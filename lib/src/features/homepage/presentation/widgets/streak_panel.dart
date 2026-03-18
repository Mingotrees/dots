// presentation/widgets/streak_panel.dart

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/entities/streak_day.dart';
import '../../domain/entities/streak_summary.dart';
import '../bloc/home_page_bloc.dart';
import '../bloc/home_page_state.dart';

// ─────────────────────────────────────────────
// THEME CONSTANTS
// ─────────────────────────────────────────────

const _bg = Color(0xff000F22);
const _cellEmpty = Color(0xFF162030);
const _textPrimary = Colors.white;
const _textMuted = Color(0xFF607A92);
const _accent = Color(0xFF7EC8E3);

const _categoryColors = <TimerCategory, Color>{
  TimerCategory.deepWork: Color(0xFF7EC8E3),
  TimerCategory.shallowWork: Color(0xFFFFC107),
  TimerCategory.breakTime: Color(0xFF4CAF50),
  TimerCategory.exercise: Color(0xFFEF5350),
};

Color _cellColor(double intensity) =>
    Color.lerp(_cellEmpty, _accent, intensity)!;

// ─────────────────────────────────────────────
// ENTRY POINT
// No BlocProvider needed — HomeBloc is already
// provided above this widget in the tree.
// ─────────────────────────────────────────────

class StreakPanel extends StatelessWidget {
  const StreakPanel({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<HomePageBloc, HomePageState>(
      builder: (context, state) {
        if (state is HomePageLoading || state is HomePageInitial) {
          return const _PanelShell(child: _LoadingSkeleton());
        }
        if (state is HomePageError) {
          return _PanelShell(
            child: Center(
              child: Text(
                'Could not load streak data',
                style: TextStyle(color: _textMuted, fontSize: 12),
              ),
            ),
          );
        }
        if (state is HomePageLoaded) {
          return _PanelShell(
            child: _StreakContent(summary: state.streakSummary),
          );
        }
        return const SizedBox.shrink();
      },
    );
  }
}

// ─────────────────────────────────────────────
// PANEL SHELL
// ─────────────────────────────────────────────

class _PanelShell extends StatelessWidget {
  final Widget child;
  const _PanelShell({required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: _bg,
        borderRadius: BorderRadius.circular(24),
      ),
      padding: const EdgeInsets.all(18),
      child: child,
    );
  }
}

// ─────────────────────────────────────────────
// MAIN CONTENT
// ─────────────────────────────────────────────

class _StreakContent extends StatelessWidget {
  final StreakSummary summary;
  const _StreakContent({required this.summary});

  @override
  Widget build(BuildContext context) {
    final today = DateTime.now();

    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Expanded(
          child: _StreakGrid(days: summary.days, today: today),
        ),
        const SizedBox(width: 16),
        _InfoPanel(summary: summary, today: today),
      ],
    );
  }
}

// ─────────────────────────────────────────────
// GRID
// ─────────────────────────────────────────────

class _StreakGrid extends StatefulWidget {
  final List<StreakDay> days;
  final DateTime today;

  const _StreakGrid({required this.days, required this.today});

  @override
  State<_StreakGrid> createState() => _StreakGridState();
}

class _StreakGridState extends State<_StreakGrid>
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
    const columns = 7;
    const spacing = 5.0;

    final firstDay = widget.days.isNotEmpty
        ? widget.days.first.date
        : widget.today;
    final padCells = firstDay.weekday % 7;
    final totalCells = padCells + widget.days.length;
    final rows = (totalCells / columns).ceil();

    return LayoutBuilder(
      builder: (context, constraints) {
        final totalSpacing = spacing * (columns - 1);
        final cellSize = ((constraints.maxWidth - totalSpacing) / columns)
            .clamp(0.0, double.infinity)
            .toDouble();
        final gridHeight = (rows * cellSize) + ((rows - 1) * spacing);

        return SizedBox(
          height: gridHeight,
          child: GridView.builder(
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 7,
              crossAxisSpacing: 5,
              mainAxisSpacing: 5,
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
                child: _StreakCell(day: day, isToday: isToday),
              );
            },
          ),
        );
      },
    );
  }
}

// ─────────────────────────────────────────────
// SINGLE CELL
// ─────────────────────────────────────────────

class _StreakCell extends StatefulWidget {
  final StreakDay day;
  final bool isToday;
  const _StreakCell({required this.day, required this.isToday});

  @override
  State<_StreakCell> createState() => _StreakCellState();
}

class _StreakCellState extends State<_StreakCell> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    final color = _cellColor(widget.day.intensity);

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
            borderRadius: BorderRadius.circular(5),
            border: widget.isToday
                ? Border.all(color: _accent, width: 1.5)
                : null,
            boxShadow: _hovered && widget.day.isActive
                ? [BoxShadow(color: color.withValues(alpha: 0.45), blurRadius: 6)]
                : null,
          ),
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────
// INFO PANEL
// ─────────────────────────────────────────────

class _InfoPanel extends StatelessWidget {
  final StreakSummary summary;
  final DateTime today;

  const _InfoPanel({required this.summary, required this.today});

  static const _months = [
    '',
    'JAN',
    'FEB',
    'MAR',
    'APR',
    'MAY',
    'JUN',
    'JUL',
    'AUG',
    'SEP',
    'OCT',
    'NOV',
    'DEC',
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          _months[today.month],
          style: const TextStyle(
            color: _textMuted,
            fontSize: 10,
            fontWeight: FontWeight.w700,
            letterSpacing: 2.5,
          ),
        ),
        Text(
          '${today.day}',
          style: const TextStyle(
            color: _textPrimary,
            fontSize: 34,
            fontWeight: FontWeight.w800,
            height: 1.05,
          ),
        ),
        const SizedBox(height: 10),
        _Stat(label: '${summary.currentStreak} day streak', icon: '🔥'),
        const SizedBox(height: 3),
        _Stat(label: '${summary.activeDays} Sessions'),
        const SizedBox(height: 3),
        _Stat(label: summary.formattedTotal),
        const SizedBox(height: 12),
        Row(
          children: TimerCategory.values.map((cat) {
            final color = _categoryColors[cat]!;
            return Padding(
              padding: const EdgeInsets.only(right: 5),
              child: Tooltip(
                message: cat.label,
                child: Container(
                  width: 8,
                  height: 8,
                  decoration: BoxDecoration(
                    color: color,
                    shape: BoxShape.circle,
                  ),
                ),
              ),
            );
          }).toList(),
        ),
      ],
    );
  }
}

class _Stat extends StatelessWidget {
  final String label;
  final String? icon;
  const _Stat({required this.label, this.icon});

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
            color: _textMuted,
            fontSize: 11,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }
}

// ─────────────────────────────────────────────
// LOADING SKELETON
// ─────────────────────────────────────────────

class _LoadingSkeleton extends StatefulWidget {
  const _LoadingSkeleton();

  @override
  State<_LoadingSkeleton> createState() => _LoadingSkeletonState();
}

class _LoadingSkeletonState extends State<_LoadingSkeleton>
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
                  crossAxisCount: 7,
                  crossAxisSpacing: 5,
                  mainAxisSpacing: 5,
                ),
                itemCount: 28,
                itemBuilder: (_, __) => Container(
                  decoration: BoxDecoration(
                    color: _cellEmpty.withOpacity(opacity),
                    borderRadius: BorderRadius.circular(5),
                  ),
                ),
              ),
            ),
            const SizedBox(width: 16),
            Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _SkeletonBox(width: 28, height: 10, opacity: opacity),
                const SizedBox(height: 4),
                _SkeletonBox(width: 44, height: 32, opacity: opacity),
                const SizedBox(height: 12),
                _SkeletonBox(width: 70, height: 10, opacity: opacity),
                const SizedBox(height: 4),
                _SkeletonBox(width: 55, height: 10, opacity: opacity),
                const SizedBox(height: 4),
                _SkeletonBox(width: 80, height: 10, opacity: opacity),
              ],
            ),
          ],
        );
      },
    );
  }
}

class _SkeletonBox extends StatelessWidget {
  final double width, height, opacity;
  const _SkeletonBox({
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
        color: _cellEmpty.withOpacity(opacity),
        borderRadius: BorderRadius.circular(4),
      ),
    );
  }
}
