import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:dots/src/common_widgets/common_widgets.dart';
import 'package:gap/gap.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lucide_icons/lucide_icons.dart';

class ProfilePageStatistics extends StatelessWidget {
  const ProfilePageStatistics({super.key});

  @override
  Widget build(BuildContext context) {
    const horizontalPadding = 30.0;
    const horizontalPaddingSub = 24.0;

    return Scaffold(
      body: AppGradientBackground(
        backgroundType: 2,
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Gap(96),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: horizontalPadding),
                child: Row(
                  children: [
                    Container(
                      height: 74,
                      width: 74,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(50),
                      ),
                    ),
                    Gap(16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'John Doe',
                            style: GoogleFonts.inter(
                              color: Colors.white,
                              fontSize: 28,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                          Gap(4),
                          Row(
                            children: [
                              Text(
                                '12 followers',
                                style: GoogleFonts.inter(
                                  color: Color.fromRGBO(255, 255, 255, 0.85),
                                  fontSize: 13,
                                ),
                              ),
                              Gap(8),
                              Text(
                                '·',
                                style: GoogleFonts.inter(
                                  color: Color.fromRGBO(255, 255, 255, 0.85),
                                ),
                              ),
                              Gap(8),
                              Text(
                                '3 following',
                                style: GoogleFonts.inter(
                                  color: Color.fromRGBO(255, 255, 255, 0.85),
                                  fontSize: 13,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              Gap(30),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: horizontalPadding),
                child: SizedBox(
                  height: 34,
                  child: Stack(
                    children: [
                      Positioned(
                        left: 0,
                        right: 0,
                        bottom: 0,
                        child: Container(
                          height: 1,
                          color: Color.fromRGBO(255, 255, 255, 0.5),
                        ),
                      ),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          _profileTab('Activities', isActive: false),
                          Gap(20),
                          Transform.translate(
                            offset: Offset(0, 1),
                            child: _profileTab('Statistics', isActive: true),
                          ),
                          Gap(20),
                          _profileTab('Friends', isActive: false),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              Gap(20),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: horizontalPadding),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Summary',
                      style: GoogleFonts.leagueSpartan(
                        color: Colors.white,
                        fontWeight: FontWeight(800),
                        fontSize: 30,
                      ),
                    ),
                    Gap(10),
                    GridView.count(
                      padding: EdgeInsets.all(0),
                      shrinkWrap: true,
                      physics: NeverScrollableScrollPhysics(),
                      crossAxisCount: 2,
                      crossAxisSpacing: 12,
                      mainAxisSpacing: 12,
                      childAspectRatio: 2.2,
                      children: [
                        _summary_modal(
                          "65",
                          "day streak",
                          "assets/profile/planet-streak-summary.svg",
                        ),
                        _summary_modal(
                          "Exercise",
                          "most used timer",
                          "assets/profile/planet-streak-summary.svg",
                        ),
                        _summary_modal(
                          "42 Hours",
                          "total time",
                          "assets/profile/planet-streak-summary.svg",
                        ),
                        _summary_modal(
                          "32",
                          "total sessions",
                          "assets/profile/planet-streak-summary.svg",
                        ),
                      ],
                    ),
                  ],
                ),
              ), 
              Gap(24),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: horizontalPadding),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Monthly',
                      style: GoogleFonts.leagueSpartan(
                        color: Colors.white,
                        fontSize: 27,
                        fontWeight: FontWeight(700),
                      ),
                    ),
                    Row(
                      children: [
                        Text(
                          'all time',
                          style: GoogleFonts.leagueSpartan(
                            color: Color.fromRGBO(255, 255, 255, 0.5),
                            fontSize: 15,
                          ),
                        ),
                        Gap(10),
                        Text(
                          'yearly',
                          style: GoogleFonts.leagueSpartan(
                            color: Color.fromRGBO(255, 255, 255, 0.5),
                            fontSize: 15,
                          ),
                        ),
                        Gap(10),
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
                padding: EdgeInsets.symmetric(horizontal: horizontalPadding),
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
                            fontWeight: FontWeight(300),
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
                        Gap(10),
                        Icon(
                          LucideIcons.chevronUp,
                          color: Colors.white,
                          size: 17,
                        ),
                      ],
                    ),
                    Gap(6),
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
                        _stat_row(
                          Colors.green,
                          'Exercise',
                          '24 hours 10 minutes',
                        ),
                        _stat_row(
                          Colors.red,
                          'Study Sesh',
                          '4 hours 8 minutes',
                        ),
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
                        Gap(10),
                        Icon(
                          LucideIcons.chevronDown,
                          color: Colors.white,
                          size: 17,
                        ),
                      ],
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

Widget _profileTab(String label, {required bool isActive}) {
  return Container(
    padding: EdgeInsets.only(bottom: 12),
    decoration: isActive
        ? BoxDecoration(
            border: Border(bottom: BorderSide(color: Colors.white, width: 1)),
          )
        : null,
    child: Text(
      label,
      style: GoogleFonts.inter(
        color: isActive ? Colors.white : Color.fromRGBO(255, 255, 255, 0.5),
        fontSize: 14,
        fontWeight: isActive ? FontWeight.w600 : FontWeight.w500,
      ),
    ),
  );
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
