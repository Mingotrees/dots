import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class OnboardingLogo extends StatelessWidget {
  const OnboardingLogo({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFF003C88),
              Color(0xFF002555),
              Color(0xFF001A3C),
              Color(0xFF000F22)
            ]
          )
        ),
        child: Flex(
          mainAxisAlignment: MainAxisAlignment.center,
          direction: Axis.vertical,
          spacing: 20,
          children: [
            SvgPicture.asset(
              'assets/icons/dots_logo.svg',
              width: 140,
              height: 140,
            ),
            Text('D O T S',
              style: TextStyle(
                color: Colors.white,
                fontSize: 40,
                fontWeight: FontWeight(1000),
              ),
            )
          ],
        ),
      ),
    );
  }
}