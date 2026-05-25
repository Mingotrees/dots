import 'package:flutter/material.dart';
import 'package:dots/src/common_widgets/common_widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
import 'package:google_fonts/google_fonts.dart';
import 'bloc/bloc.dart';

class OnboardingLogo extends StatelessWidget {
  const OnboardingLogo({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: AppGradientBackground(
        backgroundType: 2,
        child: SafeArea(
          child: LayoutBuilder(
            builder: (context, constraints) {
              final maxWidth = constraints.maxWidth;
              final buttonWidth = (maxWidth * 0.78).clamp(240.0, 340.0);
              final logoSize = (maxWidth * 0.45).clamp(130.0, 190.0);
              final titleSize = (maxWidth * 0.12).clamp(36.0, 48.0);

              return SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(20, 24, 20, 28),
                child: ConstrainedBox(
                  constraints: BoxConstraints(minHeight: constraints.maxHeight - 52),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Logo(width: logoSize, height: logoSize),
                      const Gap(16),
                      Text(
                        'dots.',
                        style: GoogleFonts.leagueSpartan(
                          color: Colors.white,
                          fontSize: titleSize,
                          letterSpacing: 6,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      const Gap(56),
                      GestureDetector(
                        onTap: () => context.read<OnboardingBloc>().add(
                              const OnboardingNextPressed(),
                            ),
                        child: Container(
                          height: 56,
                          width: buttonWidth,
                          decoration: BoxDecoration(
                            color: const Color.fromRGBO(83, 129, 178, 0.38),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Center(
                            child: Text(
                              'GET STARTED',
                              style: GoogleFonts.leagueSpartan(
                                color: Colors.white,
                                fontWeight: FontWeight.w800,
                                fontSize: 16,
                              ),
                            ),
                          ),
                        ),
                      ),
                      const Gap(14),
                      GestureDetector(
                        onTap: () => context.read<OnboardingBloc>().add(
                              const OnboardingCompleteRequested(),
                            ),
                        child: Container(
                          height: 56,
                          width: buttonWidth,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Center(
                            child: Text(
                              'SIGN UP',
                              style: GoogleFonts.leagueSpartan(
                                color: const Color.fromRGBO(0, 35, 100, 1),
                                fontWeight: FontWeight.w800,
                                fontSize: 16,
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