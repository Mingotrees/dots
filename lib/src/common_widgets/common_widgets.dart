import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class AppGradientBackground extends StatelessWidget {
  final Widget child;
  final int backgroundType;

  const AppGradientBackground({
    required this.child,
    this.backgroundType = 1,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox.expand(   // 🔥 THIS FIXES IT
      child: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: backgroundType == 1
                ? const [
                    Color(0xFF003C88),
                    Color(0xFF002555),
                    Color(0xFF001A3C),
                    Color(0xFF000F22),
                  ]
                : const [
                    Color(0xFF000F22),
                    Color(0xFF001A3C),
                    Color(0xFF002555),
                    Color(0xFF003C88),
                  ],
          ),
        ),
        child: child,
      ),
    );
  }
}

class Logo extends StatelessWidget {
  const Logo({super.key, this.width = 140, this.height = 140});

  final double width;
  final double height;

  @override
  Widget build(BuildContext context) {
    return SvgPicture.asset(
      'assets/icons/dots_logo.svg',
      width: width,
      height: height,
    );
  }
}