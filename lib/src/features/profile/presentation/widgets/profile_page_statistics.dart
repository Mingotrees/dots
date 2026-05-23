import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:google_fonts/google_fonts.dart';

class ProfilePageStatistics extends StatelessWidget {
  final int totalHours;
  final int currentStreak;
  final int longestStreak;
  final int completedSessions;

  const ProfilePageStatistics({
    super.key,
    required this.totalHours,
    required this.currentStreak,
    required this.longestStreak,
    required this.completedSessions,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 30),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _StatCard(title: 'Total Productive Hours', value: '$totalHours hrs'),
          const Gap(16),
          _StatCard(title: 'Current Streak', value: '$currentStreak days'),
          const Gap(16),
          _StatCard(title: 'Longest Streak', value: '$longestStreak days'),
          const Gap(16),
          _StatCard(title: 'Completed Sessions', value: '$completedSessions'),
          const Gap(24),
        ],
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  final String title;
  final String value;

  const _StatCard({required this.title, required this.value});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
      decoration: BoxDecoration(
        color: Colors.black.withOpacity(0.22),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: Colors.white.withOpacity(0.10)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: GoogleFonts.inter(
              color: Colors.white.withOpacity(0.72),
              fontSize: 14,
              fontWeight: FontWeight.w500,
            ),
          ),
          const Gap(8),
          Text(
            value,
            style: GoogleFonts.inter(
              color: Colors.white,
              fontSize: 24,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}
