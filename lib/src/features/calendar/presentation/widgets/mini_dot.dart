import 'package:flutter/material.dart';

class MiniDot extends StatelessWidget {
  const MiniDot({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 3.5,
      height: 3.5,
      decoration: const BoxDecoration(
        color: Color(0xFFD7DFEA),
        shape: BoxShape.circle,
      ),
    );
  }
}
