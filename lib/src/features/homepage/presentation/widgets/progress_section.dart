import 'package:flutter/material.dart';
import 'stats_card.dart';

class ProgressSection extends StatelessWidget {
  final String title;
  final String subtitle; // e.g. "JAN 30"

  const ProgressSection({
    super.key,
    this.title = "How are we doing so far?",
    this.subtitle = "JAN 30",
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 18,
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: 6),
        Text(
          subtitle,
          style: TextStyle(
            color: Colors.white.withOpacity(0.6),
            fontSize: 12,
            fontWeight: FontWeight.w500,
            letterSpacing: 1.3,
          ),
        ),
        const SizedBox(height: 14),

        // Cards row
        Row(crossAxisAlignment: CrossAxisAlignment.start, children: const []),
      ],
    );
  }
}
