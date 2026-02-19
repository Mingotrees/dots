import 'package:flutter/material.dart';


class AppGradientBackground extends StatelessWidget {
  final Widget child;

  const AppGradientBackground({
    required this.child,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox.expand(   // 🔥 THIS FIXES IT
      child: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFF052556),
              Color(0xFF001022),
            ],
          ),
        ),
        child: child,
      ),
    );
  }
}
