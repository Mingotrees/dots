import 'package:flutter/material.dart';

class OrDivider extends StatelessWidget {
  const OrDivider({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        SizedBox(
          width: 30,
          child: Divider(color: Colors.white.withOpacity(0.35), thickness: 1),
        ),
        const SizedBox(width: 12),
        Text("or", style: TextStyle(color: Colors.white.withOpacity(0.65))),
        const SizedBox(width: 12),
        SizedBox(
          width: 30,
          child: Divider(color: Colors.white.withOpacity(0.35), thickness: 1),
        ),
      ],
    );
  }
}
