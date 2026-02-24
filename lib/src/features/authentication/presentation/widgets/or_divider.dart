import 'package:flutter/material.dart';

class OrDivider extends StatelessWidget {
  const OrDivider({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      spacing: 12,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        SizedBox(
          width: 30,
          child: Divider(color: Colors.white.withValues(alpha: 0.35), thickness: 1),
        ),
        // const SizedBox(width: 12),
        Text("or", style: TextStyle(color: Colors.white.withValues(alpha: 0.65))),
        // const SizedBox(width: 12),
        SizedBox(
          width: 30,
          child: Divider(color: Colors.white.withValues(alpha:0.35), thickness: 1),
        ),
      ],
    );
  }
}
