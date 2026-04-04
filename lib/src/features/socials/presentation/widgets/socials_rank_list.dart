import 'package:flutter/material.dart';
import '../../domain/entities/leaderboard_entry.dart';
import 'socials_rank_item.dart';

class SocialsRankList extends StatelessWidget {
  final List<LeaderboardEntry> entries;

  const SocialsRankList({super.key, required this.entries});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: entries.map((entry) {
        return SocialsRankItem(
          rank: entry.rank.toString().padLeft(2, '0'),
          name: entry.name,
          days: '${entry.streakDays} days',
          hours: '${entry.totalHours} hours',
        );
      }).toList(),
    );
  }
}
