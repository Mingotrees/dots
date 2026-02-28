import 'package:flutter/material.dart';
import 'package:dots/src/common_widgets/common_widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:gap/gap.dart';
import 'bloc/onboarding_bloc.dart';
import 'bloc/onboarding_event.dart';

class OnboardingStreaks extends StatelessWidget {
  const OnboardingStreaks({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: AppGradientBackground(
        backgroundType: 2,
        child: Center(
            child: Flex(
            direction: Axis.vertical,
            children: [
              SizedBox(height: 100),
              Text(
                'Streak Panels',
                style: GoogleFonts.leagueSpartan(
                  color: Colors.white,
                  fontSize: 65,
                  fontWeight: FontWeight.w700,
                ),
              ),
              SizedBox(height: 70),
              Container(
                width: 200,
                height: 232,
                decoration: BoxDecoration(
                  color: Color.fromRGBO(0, 0, 0, 0.5),
                  borderRadius: BorderRadius.circular(15),
                  ),
                  child: GridView.count(
                  crossAxisCount: 7,
                  crossAxisSpacing: 3,
                  mainAxisSpacing: 3, // Added this so vertical gaps match horizontal gaps
                  padding: const EdgeInsets.all(10),
                  children: [
                    // ROW 1: Headers
                    _text('JAN'), _empty(), _empty(), _empty(), _text('FEB'), _empty(), _empty(),

                    // ROW 2
                    _box(0.4), _box(0.4), _box(0.8), _box(0.6), _empty(), _empty(), _empty(),
                    // ROW 3
                    _box(0.8), _box(0.6), _box(0.4), _box(0.8), _empty(), _empty(), _empty(),
                    // ROW 4
                    _box(0.4), _box(0.8), _box(0.8), _box(0.8), _empty(), _empty(), _empty(),
                    // ROW 5 (Notice column 4 stops having boxes here in the image)
                    _box(0.6), _box(0.4), _box(0.8), _empty(),  _empty(), _empty(), _empty(),
                    // ROW 6
                    _box(1.0), _box(0.8), _box(0.4), _empty(),  _empty(), _empty(), _empty(),
                    // ROW 7
                    _box(0.4), _box(0.4), _box(0.6), _empty(),  _empty(), _empty(), _empty(),
                    // ROW 8
                    _box(0.8), _box(1.0), _box(0.4), _empty(),  _empty(), _empty(), _empty(),
                  ],
                ),
              ),
              Gap(80),

              Padding(
                padding: EdgeInsets.symmetric(horizontal: 25),
                child: Text(
                  'Stay focused, one session at a time. Use timed focus blocks to beat distractions and get more done without burnout.',
                  textAlign: TextAlign.center,
                  style: GoogleFonts.inter(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.w300,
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
                              fontWeight: FontWeight.w800,
                          ),
                        ),
                      ),
                    ),
                    Gap(20),
                    GestureDetector(
                      onTap: () => context.read<OnboardingBloc>().add(
                            const OnboardingCompleteRequested(),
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
                          'Finish',
                          style: GoogleFonts.inter(
                            fontSize: 16,
                            color: Color(0xff000F22),
                              fontWeight: FontWeight.w800,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              ],
            ),
          ),
        ),
      );
  }
}

Widget _text(String text) {
  return Center(
    child: Text(
      text,
      style: GoogleFonts.inter(
        color: Colors.white,
        fontSize: 13,
      ),
    ),
  );
}

Widget _empty() {
  return const SizedBox.shrink(); 
}

Widget _box(double opacity) {
  return Container(
    decoration: BoxDecoration(
      color: Color.fromRGBO(138, 181, 217, opacity),
      borderRadius: BorderRadius.circular(4), 
    ),
  );
}