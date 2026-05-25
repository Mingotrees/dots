import 'package:flutter/material.dart';
import 'package:dots/src/common_widgets/common_widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:gap/gap.dart';
import 'bloc/bloc.dart';

class OnboardingStreaks extends StatelessWidget {
  const OnboardingStreaks({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: AppGradientBackground(
        backgroundType: 2,
        child: SafeArea(
          child: LayoutBuilder(
            builder: (context, constraints) {
              final maxWidth = constraints.maxWidth;
              final titleSize = (maxWidth * 0.16).clamp(40.0, 65.0);
              final panelWidth = (maxWidth * 0.56).clamp(180.0, 240.0);
              final bodyFontSize = (maxWidth * 0.045).clamp(15.0, 18.0);

              return SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(20, 20, 20, 24),
                child: Column(
                  children: [
                    Text(
                      'Streak Panels',
                      style: GoogleFonts.leagueSpartan(
                        color: Colors.white,
                        fontSize: titleSize,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const Gap(30),
                    Container(
                      width: panelWidth,
                      height: panelWidth * 1.16,
                      decoration: BoxDecoration(
                        color: const Color.fromRGBO(0, 0, 0, 0.5),
                        borderRadius: BorderRadius.circular(15),
                      ),
                      child: GridView.count(
                        physics: const NeverScrollableScrollPhysics(),
                        crossAxisCount: 7,
                        crossAxisSpacing: 3,
                        mainAxisSpacing: 3,
                        padding: const EdgeInsets.all(10),
                        children: [
                          _text('JAN'), _empty(), _empty(), _empty(), _text('FEB'), _empty(), _empty(),
                          _box(0.4), _box(0.4), _box(0.8), _box(0.6), _empty(), _empty(), _empty(),
                          _box(0.8), _box(0.6), _box(0.4), _box(0.8), _empty(), _empty(), _empty(),
                          _box(0.4), _box(0.8), _box(0.8), _box(0.8), _empty(), _empty(), _empty(),
                          _box(0.6), _box(0.4), _box(0.8), _empty(), _empty(), _empty(), _empty(),
                          _box(1.0), _box(0.8), _box(0.4), _empty(), _empty(), _empty(), _empty(),
                          _box(0.4), _box(0.4), _box(0.6), _empty(), _empty(), _empty(), _empty(),
                          _box(0.8), _box(1.0), _box(0.4), _empty(), _empty(), _empty(), _empty(),
                        ],
                      ),
                    ),
                    const Gap(34),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 8),
                      child: Text(
                        'Track your consistency and build momentum one day at a time. Small streaks stack into big progress.',
                        textAlign: TextAlign.center,
                        style: GoogleFonts.inter(
                          color: Colors.white,
                          fontSize: bodyFontSize,
                          fontWeight: FontWeight.w300,
                        ),
                      ),
                    ),
                    const Gap(28),
                    Wrap(
                      spacing: 20,
                      runSpacing: 12,
                      alignment: WrapAlignment.center,
                      children: [
                        GestureDetector(
                          onTap: () => context.read<OnboardingBloc>().add(
                                const OnboardingBackPressed(),
                              ),
                          child: Container(
                            height: 56,
                            alignment: Alignment.center,
                            padding: const EdgeInsets.symmetric(horizontal: 30),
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
                        GestureDetector(
                          onTap: () => context.read<OnboardingBloc>().add(
                                const OnboardingCompleteRequested(),
                              ),
                          child: Container(
                            height: 56,
                            alignment: Alignment.center,
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(16),
                            ),
                            padding: const EdgeInsets.symmetric(horizontal: 34),
                            child: Text(
                              'Finish',
                              style: GoogleFonts.inter(
                                fontSize: 16,
                                color: const Color(0xff000F22),
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              );
            },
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