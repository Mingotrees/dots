import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:dots/src/common_widgets/common_widgets.dart';
import 'package:gap/gap.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lucide_icons/lucide_icons.dart';

class ProfilePageFriends extends StatelessWidget {
  const ProfilePageFriends({super.key});

  @override
  Widget build(BuildContext context) {
    const horizontalPadding = 30.0;
    const horizontalPaddingSub = 24.0;
    const headerSize = 27.0;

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
                            child: _profileTab('Statistics', isActive: false),
                          ),
                          Gap(20),
                          _profileTab('Friends', isActive: true),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              Gap(20),
              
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
