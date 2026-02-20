import 'package:flutter/material.dart';
import 'package:dots/src/common_widgets/common_widgets.dart';
import 'package:google_fonts/google_fonts.dart';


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
              Color(0xFF000F22),
              Color(0xFF001A3C),
              Color(0xFF002555),
              Color(0xFF003C88),
            ]
          )
        ),
        child: Flex(
          mainAxisAlignment: MainAxisAlignment.center,
          direction: Axis.vertical,
          spacing: 50,
          children: [
            const Logo(width: 170, height: 170),
            Text('dots.',
              style: GoogleFonts.leagueSpartan(
                color: Colors.white,
                fontSize: 60,
                letterSpacing: 7,
                fontWeight: FontWeight(800),
              ),
            )
          ],
        ),
      ),
    );
  }
}