import 'package:flutter/material.dart';
import 'package:dots/src/common_widgets/common_widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:gap/gap.dart';
import 'bloc/onboarding_bloc.dart';
import 'bloc/onboarding_event.dart';

class OnboardingFtimers extends StatelessWidget {
  const OnboardingFtimers({super.key});

  @override
  Widget build(BuildContext context) {
    return AppGradientBackground(
      backgroundType: 2,
      child: Center(
          child: Flex(
            direction: Axis.vertical,
            children: [
              SizedBox(height: 100),
              Text(
                'Focus Timers',
                style: GoogleFonts.leagueSpartan(
                  color: Colors.white,
                  fontSize: 45,
                  fontWeight: FontWeight(700),
                ),
              ),
              SizedBox(height: 70),
              Column(
                children: [
                  _timer('Study', '1hr', Colors.green[600]!),
                  Gap(10),
                  _timer('Exercise', '1hr30m', Colors.red[600]!),
                  Gap(10),

                  Container(
                    width: 209,
                    height: 80,
                    padding: EdgeInsets.symmetric(horizontal: 10, vertical: 15),
                    decoration: BoxDecoration(
                      border: BoxBorder.all(color: Color(0xff000F22), width: 5),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Icon(LucideIcons.plus, color: Colors.white, size: 23),
                        Gap(10),
                        Text(
                          'Add Timer',
                          style: GoogleFonts.inter(
                            color: Colors.white,
                            fontSize: 15,
                            fontWeight: FontWeight(800),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              Gap(80),
              Padding(
                padding: EdgeInsetsGeometry.symmetric(horizontal: 25),
                child: Text(
                  'Stay focused, one session at a time. Use timed focus blocks to beat distractions and get more done without burnout.',
                  textAlign: TextAlign.center,
                  style: GoogleFonts.inter(
                    color: Colors.white,
                    fontSize: 15,
                    fontWeight: FontWeight(300),
                  ),
                ),
              ),
              const Spacer(),
              Padding(
                padding: const EdgeInsets.only(bottom: 60),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    GestureDetector(
                      onTap: () => context.read<OnboardingBloc>().add(
                            const OnboardingBackPressed(),
                          ),
                      child: Container(
                        height: 60,
                        alignment: Alignment.center,
                        padding: EdgeInsets.symmetric(horizontal: 30),
                        child: Text(
                          'Back',
                          style: GoogleFonts.inter(
                            fontSize: 16,
                            color: Colors.white,
                            fontWeight: FontWeight(800),
                          ),
                        ),
                      ),
                    ),
                    Gap(20),
                    GestureDetector(
                      onTap: () => context.read<OnboardingBloc>().add(
                            const OnboardingNextPressed(),
                          ),
                      child: Container(
                        height: 60,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(16),
                        ),
                        padding: EdgeInsets.symmetric(horizontal: 34),
                        child: Text(
                          'Continue',
                          style: GoogleFonts.inter(
                            fontSize: 16,
                            color: Color(0xff000F22),
                            fontWeight: FontWeight(800),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              )
            ],
          ),
        ),
    );
  }
}


Widget _timer(String text, String time, Color color) {
  return Container(
    width: 209,
    height: 80,
    padding: EdgeInsets.symmetric(horizontal: 0, vertical: 15),
    decoration: BoxDecoration(
      color: Color(0xff000F22),
      borderRadius: BorderRadius.circular(16),
    ),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Container(
          width: 10,
          height: 10,
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(20),
          ),
        ),
        Gap(15),
        Text(
          text,
          style: GoogleFonts.leagueSpartan(
            color: Colors.white,
            fontSize: 20,
          ),
        ),
        Gap(15),
        Text(
          '|',
          style: GoogleFonts.inter(
            color: Colors.white,
            fontSize: 30,
          ),
        ),
        Gap(15),
        Text(
          time,
          style: GoogleFonts.leagueSpartan(
            color: Colors.white,
            fontSize: 15,
            fontWeight: FontWeight(800),
          ),
        ),
      ],
    ),
  );
}