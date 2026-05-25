import 'package:flutter/material.dart';
import 'package:dots/src/common_widgets/common_widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:gap/gap.dart';
import 'bloc/bloc.dart';

class OnboardingFtimers extends StatelessWidget {
  const OnboardingFtimers({super.key});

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
              final bodyFontSize = (maxWidth * 0.045).clamp(15.0, 18.0);

              return SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(20, 20, 20, 24),
                child: Column(
                  children: [
                    Text(
                      'Focus Timers',
                      style: GoogleFonts.leagueSpartan(
                        color: Colors.white,
                        fontSize: titleSize,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const Gap(30),
                    TimerWidget(
                      text: 'Study',
                      time: '1hr',
                      color: Colors.green[600]!,
                      width: (maxWidth * 0.55).clamp(170.0, 240.0),
                    ),
                    const Gap(10),
                    TimerWidget(
                      text: 'Exercise',
                      time: '1hr30m',
                      color: Colors.red[600]!,
                      width: (maxWidth * 0.55).clamp(170.0, 240.0),
                    ),
                    const Gap(10),
                    Container(
                      width: (maxWidth * 0.6).clamp(190.0, 260.0),
                      height: 72,
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 15),
                      decoration: BoxDecoration(
                        border: Border.all(color: const Color(0xff000F22), width: 5),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Center(
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Icon(LucideIcons.plus, color: Colors.white, size: 23),
                            const Gap(10),
                            Text(
                              'Add Timer',
                              style: GoogleFonts.inter(
                                color: Colors.white,
                                fontSize: 15,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const Gap(34),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 8),
                      child: Text(
                        'Stay focused, one session at a time. Use timed focus blocks to beat distractions and get more done without burnout.',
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
                                const OnboardingNextPressed(),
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
                              'Continue',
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


