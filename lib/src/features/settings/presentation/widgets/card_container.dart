import 'package:flutter/material.dart';

class CardContainer extends StatelessWidget {
  final Widget child;

  const CardContainer({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: const Color(0xFF0A1B33),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFF12274A)),
      ),
      child: child,
    );
  }
}
