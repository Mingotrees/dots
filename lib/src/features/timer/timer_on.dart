import 'package:flutter/material.dart';
import 'package:dots/src/common_widgets/common_widgets.dart';
import 'package:flutter/rendering.dart';
import 'package:google_fonts/google_fonts.dart';

class TimerOn extends StatelessWidget {
  const TimerOn({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: AppGradientBackground(
        backgroundType: 4,
        child: Center(
          child: Text(
            '25:00',
            style: GoogleFonts.leagueSpartan(
              color: Colors.white,
              fontWeight: FontWeight(700),
              fontSize: 80,
            ),
          ),
        ),
      ),
    );
  }
}
