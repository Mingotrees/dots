import 'package:dots/src/common_widgets/common_widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'bloc/onboarding_bloc.dart';
import 'bloc/onboarding_event.dart';
import 'package:gap/gap.dart';

class OnboardingRome extends StatelessWidget {
  const OnboardingRome({super.key});

  @override
  Widget build(BuildContext context) {
    return AppGradientBackground(
        backgroundType: 2,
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
            Gap(18),
            SvgPicture.asset(
              'assets/onboarding/rome.svg',
              height: 300,
              colorFilter: const ColorFilter.mode(
                Colors.white,
                BlendMode.srcIn,
              ),
            ),
            Container(
              width: double.infinity,
              padding: EdgeInsets.symmetric(horizontal: 20, vertical: 0),
              child: Text(
                'Big goals don’t happen overnight. Build better habits one small win at a time. We’ll help you stay consistent — progress, not perfection.',
                textAlign: TextAlign.center,
                style: GoogleFonts.inter(
                  color: Colors.white,
                  fontSize: 15,
                  height: 1.2,
                ),
              ),
            ),
            Gap(239),
            ElevatedButton(
              onPressed: () => context.read<OnboardingBloc>().add(
                    const OnboardingNextPressed(),
                  ), 
                child: Container(
                  height: 60,
                  width: 296,
                  child: Center(
                    child: Text('PROCEED',
                      style: GoogleFonts.leagueSpartan( 
                        color: Color(0xFF000F22),
                        fontSize: 16,
                        fontWeight: FontWeight.w800,
                      )
                    ),
                  )
              )
            )  
          ],
         )
        ),
    );
  }
}