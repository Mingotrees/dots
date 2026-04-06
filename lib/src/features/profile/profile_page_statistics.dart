import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:skeletonizer/skeletonizer.dart';

class ProfilePageStatistics extends StatelessWidget {
  final bool isLoading;

  const ProfilePageStatistics({super.key, this.isLoading = false});

  @override
  Widget build(BuildContext context) {
    const horizontalPadding = 30.0;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: horizontalPadding),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Summary',
                style: GoogleFonts.leagueSpartan(
                  color: Colors.white,
                  fontWeight: FontWeight.w800,
                  fontSize: 30,
                ),
              ),
              const Gap(10),
              Skeletonizer(
                enabled: isLoading,
                child: GridView.count(
                  padding: const EdgeInsets.all(0),
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  crossAxisCount: 2,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                  childAspectRatio: 2.2,
                  children: [
                    _summary_modal(
                      '65',
                      'day streak',
                      'assets/profile/planet-streak-summary.svg',
                    ),
                    _summary_modal(
                      'Exercise',
                      'most used timer',
                      'assets/profile/planet-streak-summary.svg',
                    ),
                    _summary_modal(
                      '42 Hours',
                      'total time',
                      'assets/profile/planet-streak-summary.svg',
                    ),
                    _summary_modal(
                      '32',
                      'total sessions',
                      'assets/profile/planet-streak-summary.svg',
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        const Gap(24),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: horizontalPadding),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Monthly',
                style: GoogleFonts.leagueSpartan(
                  color: Colors.white,
                  fontSize: 27,
                  fontWeight: FontWeight.w700,
                ),
              ),
              Row(
                children: [
                  Text(
                    'all time',
                    style: GoogleFonts.leagueSpartan(
                      color: const Color.fromRGBO(255, 255, 255, 0.5),
                      fontSize: 15,
                    ),
                  ),
                  const Gap(10),
                  Text(
                    'yearly',
                    style: GoogleFonts.leagueSpartan(
                      color: const Color.fromRGBO(255, 255, 255, 0.5),
                      fontSize: 15,
                    ),
                  ),
                  const Gap(10),
                  Text(
                    'monthly',
                    style: GoogleFonts.leagueSpartan(
                      color: Colors.white,
                      fontSize: 15,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: horizontalPadding),
          child: Skeletonizer(
            enabled: isLoading,
            child: Column(
              spacing: 10,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Timers',
                      style: GoogleFonts.inter(
                        color: Colors.white,
                        fontSize: 20,
                      ),
                    ),
                    Text(
                      '32 sessions',
                      style: GoogleFonts.inter(
                        color: Colors.white,
                        fontSize: 15,
                        fontWeight: FontWeight.w300,
                      ),
                    ),
                  ],
                ),
                Column(
                  spacing: 10,
                  children: [
                    _stat_row(Colors.green, 'Exercise', '10 sessions'),
                    _stat_row(Colors.red, 'Study Sesh', '4 sessions'),
                    _stat_row(Colors.yellow, 'Meditate', '3 sessions'),
                    _stat_row(Colors.pink, 'Jackol', '3 sessions'),
                    _stat_row(Colors.orange, 'Meditate', '3 sessions'),
                    _stat_row(Colors.blue, 'Meditate', '3 sessions'),
                  ],
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'View Less',
                      style: GoogleFonts.inter(color: Colors.white),
                    ),
                    const Gap(10),
                    const Icon(
                      LucideIcons.chevronUp,
                      color: Colors.white,
                      size: 17,
                    ),
                  ],
                ),
                const Gap(6),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Total Time',
                      style: GoogleFonts.inter(
                        color: Colors.white,
                        fontSize: 20,
                      ),
                    ),
                    Text(
                      '32 Hours 3 Minutes',
                      style: GoogleFonts.inter(color: Colors.white),
                    ),
                  ],
                ),
                Column(
                  spacing: 10,
                  children: [
                    _stat_row(Colors.green, 'Exercise', '24 hours 10 minutes'),
                    _stat_row(Colors.red, 'Study Sesh', '4 hours 8 minutes'),
                    _stat_row(Colors.yellow, 'Meditate', '10 minutes'),
                  ],
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'View More',
                      style: GoogleFonts.inter(color: Colors.white),
                    ),
                    const Gap(10),
                    const Icon(
                      LucideIcons.chevronDown,
                      color: Colors.white,
                      size: 17,
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

Widget _summary_modal(String data, String helper, String path) {
  return Container(
    padding: EdgeInsets.symmetric(horizontal: 10),
    decoration: BoxDecoration(
      color: Color.fromRGBO(0, 0, 0, 0.5),
      borderRadius: BorderRadius.circular(14),
    ),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        SvgPicture.asset(path, height: 28),
        Gap(10),
        Padding(
          padding: EdgeInsets.symmetric(vertical: 17),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                data,
                style: GoogleFonts.inter(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight(700),
                  height: 1,
                ),
              ),
              Text(
                helper,
                style: GoogleFonts.inter(
                  color: Color.fromRGBO(255, 255, 255, 0.5),
                  fontSize: 10,
                ),
              ),
            ],
          ),
        ),
      ],
    ),
  );
}

Widget _stat_row(Color color, String name, String data) {
  return Padding(
    padding: EdgeInsets.symmetric(horizontal: 10),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Flex(
          spacing: 8,
          direction: Axis.horizontal,
          children: [
            SvgPicture.asset(
              'assets/profile/sphere.svg',
              colorFilter: ColorFilter.mode(color, BlendMode.srcIn),
            ),
            Text(
              name,
              style: GoogleFonts.leagueSpartan(
                color: Colors.white,
                fontSize: 18,
              ),
            ),
          ],
        ),
        Text(data, style: GoogleFonts.inter(color: Colors.white, fontSize: 14)),
      ],
    ),
  );
}
