import 'package:flutter/material.dart';
import 'package:dots/src/common_widgets/common_widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
import 'package:google_fonts/google_fonts.dart';
import 'bloc/onboarding_bloc.dart';
import 'bloc/onboarding_event.dart';

class OnboardingLogo extends StatelessWidget {
  const OnboardingLogo({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: AppGradientBackground(
        backgroundType: 2,
        child: Flex(
          mainAxisAlignment: MainAxisAlignment.center,
          direction: Axis.vertical,
          children: [
            const Logo(width: 180, height: 180),
          Gap(18),
            Text('dots.',
              style: GoogleFonts.leagueSpartan(
                color: Colors.white,
                fontSize: 45,
                letterSpacing: 7,
                fontWeight: FontWeight(800),
              ),
            ),
            Gap(130),
            Column(
              children: [
                GestureDetector(
                  onTap: () => context.read<OnboardingBloc>().add(
                        const OnboardingNextPressed(),
                      ),
                  child: Container(
                  height: 60,
                  width: 300,
                  decoration: BoxDecoration(
                    color: Color.fromRGBO(83, 129, 178, 0.38),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Center(
                    child: Text('GET STARTED',
                    style: GoogleFonts.leagueSpartan(
                      color: Colors.white,
                      fontWeight: FontWeight(800),
                      fontSize: 16,
                    ),),
                  )
                ),
                ),
                Gap(16),
                GestureDetector(
                  onTap: () => context.read<OnboardingBloc>().add(
                        const OnboardingCompleteRequested(),
                      ),
                  child: Container(
                  height: 60,
                  width: 300,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Center(
                    child: Text('SIGN UP',
                    style: GoogleFonts.leagueSpartan(
                      color: Color.fromRGBO(0, 35, 100, 1) ,
                      fontWeight: FontWeight(800),
                      fontSize: 16,
                    ),),
                  )
                ),
                ),
              ],  
            )
          ],
        ),
      )
    );
  }
}