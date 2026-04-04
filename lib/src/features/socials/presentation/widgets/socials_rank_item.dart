import 'package:flutter/material.dart';

class SocialsRankItem extends StatelessWidget {
  final String rank;
  final String name;
  final String days;
  final String hours;

  const SocialsRankItem({
    super.key,
    required this.rank,
    required this.name,
    required this.days,
    required this.hours,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 26),
      child: Row(
        children: [
          SizedBox(
            width: 72,
            child: Text(
              rank,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 40,
                fontWeight: FontWeight.w800,
                height: 1,
              ),
            ),
          ),
          Expanded(
            child: Text(
              name,
              style: const TextStyle(color: Colors.white, fontSize: 18),
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                days,
                style: const TextStyle(color: Colors.white, fontSize: 16),
              ),
              Text(
                hours,
                style: TextStyle(
                  color: Colors.white.withOpacity(0.85),
                  fontSize: 15,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
