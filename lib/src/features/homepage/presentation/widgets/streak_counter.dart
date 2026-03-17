import 'package:flutter/material.dart';

class StreakCounter extends StatelessWidget {
  final int days;

  const StreakCounter({super.key, required this.days});

  @override
  Widget build(BuildContext context) {
    return RichText(
      text: TextSpan(
        children: [
          TextSpan(
            text: "$days",
            style: const TextStyle(
              fontSize: 100,
              fontWeight: FontWeight.w800,
              color: Colors.white,
              height: 0.9,
            ),
          ),
          WidgetSpan(
            alignment: PlaceholderAlignment.bottom,
            child: Padding(
              padding: const EdgeInsets.only(left: 6, bottom: 6),
              child: Text(
                "days",
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.white.withOpacity(0.75),
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
