import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

import '../../domain/entities/leaderboard_entry.dart';

class SocialsYouCard extends StatelessWidget {
  final LeaderboardEntry user;

  const SocialsYouCard({super.key, required this.user});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 102,
      padding: const EdgeInsets.symmetric(horizontal: 20),
      decoration: BoxDecoration(
        color: const Color(0xFF86A9CE),
        borderRadius: BorderRadius.circular(28),
      ),
      child: Row(
        children: [
          Container(
            width: 72,
            height: 72,
            decoration: const BoxDecoration(
              color: Colors.white,
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.person_outline,
              color: Colors.black,
              size: 36,
            ),
          ),
          const Gap(16),
          Expanded(
            child: Text(
              user.name,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 22,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          Text(
            '${user.streakDays} days',
            style: TextStyle(
              color: Colors.white.withOpacity(0.95),
              fontSize: 18,
            ),
          ),
          const Gap(20),
          Text(
            '${user.totalHours} hours',
            style: TextStyle(
              color: Colors.white.withOpacity(0.95),
              fontSize: 18,
            ),
          ),
        ],
      ),
    );
  }
}
