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
    return Scaffold(
      body: AppGradientBackground(
        backgroundType: 2,
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 26, vertical: 10),
          child: Column(
            children: [
              Gap(100),
              Text(
                'Rome was not built in a day',
                style: GoogleFonts.leagueSpartan(
                  color: Colors.white,
                  fontSize: 54,
                  fontWeight: FontWeight.w700,
                  height: 0.9
                ),
              ),
              Gap(20),
              SvgPicture.asset(
              'assets/onboarding/rome.svg',
              height: 310,
              colorFilter: const ColorFilter.mode(
                Colors.white,
                BlendMode.srcIn,
              ),
              ),
              Text('Big goals don’t happen overnight. Build better habits one small win at a time. We’ll help you stay consistent — progress, not perfection.',
              textAlign: TextAlign.center,
              style: GoogleFonts.inter(
                color: Colors.white,
                fontSize: 18,
                fontStyle: FontStyle.italic,
              ),
              ),
              Gap(140),
              ElevatedButton(
              onPressed: () => context.read<OnboardingBloc>().add(
                    const OnboardingNextPressed(),
                  ), 
                child: SizedBox(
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
          ),
        ),
      )
    ); 
  }
}