import 'package:flutter/material.dart';
import 'package:dots/src/common_widgets/common_widgets.dart';
import 'package:flutter/rendering.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:gap/gap.dart';

class TimerOn extends StatelessWidget {
  const TimerOn({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: AppGradientBackground(
        backgroundType: 4,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Gap(10),
            Text(
              '25:00',
              style: GoogleFonts.leagueSpartan(
                color: Colors.white,
                fontWeight: FontWeight.w700,
              fontSize: 114,
              ),
            ),
            Gap(10),
            Text(
              'hold to stop',
              style: GoogleFonts.inter(
                color: Color.fromRGBO(255, 255, 255, 0.6),
                fontWeight: FontWeight.w300,
                fontSize: 19,
              ),
            )
          ],
        ),
      ),
    );
  }
}
