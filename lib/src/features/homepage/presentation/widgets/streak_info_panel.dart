import 'package:flutter/material.dart';

import '../../domain/entities/streak_day.dart';
import '../../domain/entities/streak_summary.dart';
import 'streak_panel_theme.dart';
import 'streak_stat.dart';

class StreakInfoPanel extends StatelessWidget {
  final StreakSummary summary;
  final DateTime today;

  const StreakInfoPanel({
    super.key,
    required this.summary,
    required this.today,
  });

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
            color: streakPanelTextMuted,
            fontSize: 10,
            fontWeight: FontWeight.w700,
            letterSpacing: 2.5,
          ),
        ),
        Text(
          '${today.day}',
          style: const TextStyle(
            color: streakPanelTextPrimary,
            fontSize: 34,
            fontWeight: FontWeight.w800,
            height: 1.05,
          ),
        ),
        const SizedBox(height: 10),
        StreakStat(label: '${summary.currentStreak} day streak', icon: '🔥'),
        const SizedBox(height: 3),
        StreakStat(label: '${summary.activeDays} Sessions'),
        const SizedBox(height: 3),
        StreakStat(label: summary.formattedTotal),
        const SizedBox(height: 12),
        Row(
          children: TimerCategory.values.map((cat) {
            final color = streakPanelCategoryColors[cat]!;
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
