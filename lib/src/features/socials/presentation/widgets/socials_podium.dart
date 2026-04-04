import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

import '../../domain/entities/leaderboard_entry.dart';
import 'podium_person.dart';

class SocialsPodium extends StatelessWidget {
  final List<LeaderboardEntry> topThree;

  const SocialsPodium({super.key, required this.topThree});

  @override
  Widget build(BuildContext context) {
    if (topThree.length < 3) {
      return const SizedBox.shrink();
    }

    final first = topThree[0];
    final second = topThree[1];
    final third = topThree[2];

    return Row(
      crossAxisAlignment: CrossAxisAlignment.end,
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(
          child: PodiumPerson(
            name: second.name,
            days: second.streakDays,
            hours: second.totalHours,
            barHeight: 150,
            barColor: const Color(0xFFA9CBE5),
            astronautAsset: "assets/icons/astronaut1.svg",
          ),
        ),
        const Gap(14),
        Expanded(
          child: PodiumPerson(
            name: first.name,
            days: first.streakDays,
            hours: first.totalHours,
            barHeight: 255,
            barColor: const Color(0xFF6E97C6),
            astronautAsset: "assets/icons/astronaut2.svg",
          ),
        ),
        const Gap(14),
        Expanded(
          child: PodiumPerson(
            name: third.name,
            days: third.streakDays,
            hours: third.totalHours,
            barHeight: 210,
            barColor: const Color(0xFF88A9D1),
            astronautAsset: "assets/icons/astronaut3.svg",
          ),
        ),
      ],
    );
  }
}
