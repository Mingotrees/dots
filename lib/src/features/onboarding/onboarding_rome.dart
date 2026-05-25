import 'package:dots/src/common_widgets/common_widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'bloc/bloc.dart';
import 'package:gap/gap.dart';

class OnboardingRome extends StatelessWidget {
  const OnboardingRome({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: AppGradientBackground(
        backgroundType: 2,
        child: SafeArea(
          child: LayoutBuilder(
            builder: (context, constraints) {
              final maxWidth = constraints.maxWidth;
              final titleSize = (maxWidth * 0.14).clamp(38.0, 54.0);
              final artHeight = (constraints.maxHeight * 0.33).clamp(180.0, 320.0);
              final buttonWidth = (maxWidth * 0.8).clamp(230.0, 320.0);

              return SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(24, 20, 24, 24),
                child: ConstrainedBox(
                  constraints: BoxConstraints(minHeight: constraints.maxHeight - 44),
                  child: Column(
                    children: [
                      const Gap(18),
                      Text(
                        'Rome was not built in a day',
                        textAlign: TextAlign.center,
                        style: GoogleFonts.leagueSpartan(
                          color: Colors.white,
                          fontSize: titleSize,
                          fontWeight: FontWeight.w700,
                          height: 0.9,
                        ),
                      ),
                      const Gap(18),
                      SvgPicture.asset(
                        'assets/onboarding/rome.svg',
                        height: artHeight,
                        colorFilter: const ColorFilter.mode(
                          Colors.white,
                          BlendMode.srcIn,
                        ),
                      ),
                      const Gap(18),
                      Text(
                        'Big goals don\'t happen overnight. Build better habits one small win at a time. We\'ll help you stay consistent - progress, not perfection.',
                        textAlign: TextAlign.center,
                        style: GoogleFonts.inter(
                          color: Colors.white,
                          fontSize: (maxWidth * 0.045).clamp(15.0, 18.0),
                          fontStyle: FontStyle.italic,
                        ),
                      ),
                      const Gap(22),
                      ElevatedButton(
                        onPressed: () => context.read<OnboardingBloc>().add(
                              const OnboardingNextPressed(),
                            ),
                        child: SizedBox(
                          height: 56,
                          width: buttonWidth,
                          child: Center(
                            child: Text(
                              'PROCEED',
                              style: GoogleFonts.leagueSpartan(
                                color: const Color(0xFF000F22),
                                fontSize: 16,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      )
    ); 
  }
}