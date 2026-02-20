import 'dart:ffi';
import 'package:dots/src/common_widgets/app_background.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:fluttersdk_wind/fluttersdk_wind.dart';
import 'package:google_fonts/google_fonts.dart';

class OnboardingRome extends StatelessWidget {
  const OnboardingRome({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: AppGradientBackground(
        child: Padding( 
              padding: EdgeInsets.fromLTRB(0, 100, 0, 0), 
         child: Flex(
          direction: Axis.vertical,
          children: [
            Container(
              width: double.infinity,
              padding: EdgeInsets.fromLTRB(20, 0, 36, 0),
              child: Text(
                'Rome was not built in a day',
                style: GoogleFonts.leagueSpartan(
                  fontSize: 50,
                  color: const Color.fromARGB(255, 255, 255, 255),
                  fontWeight: FontWeight.w700,
                  height: 0.9,
                ),
              ),
            ),
            SvgPicture.asset(
              'assets/onboarding/rome.svg',
              colorFilter: const ColorFilter.mode(
                Colors.white,
                BlendMode.srcIn,
              ),
            ),
            Container(
              width: double.infinity,
              padding: EdgeInsets.fromLTRB(10, 40, 0, 10),
              child: Text(
                'Big goals don’t happen overnight. Build better habits one small win at a time. We’ll help you stay consistent — progress, not perfection.',
                textAlign: TextAlign.center,
                style: GoogleFonts.inter(
                  color: Colors.white,
                  fontSize: 17,
                  height: 1.2,
                ),
              ),
            ),
            const SizedBox(height: 190),
            ElevatedButton(
              onPressed: dummyFunction, 
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 120, vertical: 10),
                  child: Text('Get Started',
                    style: GoogleFonts.leagueSpartan( 
                      color: Color(0xFF000F22),
                      fontSize: 18,
                      fontWeight: FontWeight.w700,
                    )
                  ),
                )
            )  
          ],
         )
        ),
      ),
    );
  }
}

void dummyFunction() {
  debugPrint('dummy function called');
}