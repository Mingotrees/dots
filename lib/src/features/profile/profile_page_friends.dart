import 'package:flutter/material.dart';
import 'package:dots/src/common_widgets/common_widgets.dart';
import 'package:gap/gap.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:skeletonizer/skeletonizer.dart';
import 'package:lucide_icons/lucide_icons.dart';

class ProfilePageFriends extends StatelessWidget {
  const ProfilePageFriends({super.key});

  @override
  Widget build(BuildContext context) {
    const horizontalPadding = 30.0;
    const horizontalPaddingSub = 24.0;
    const headerSize = 25.0;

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
              Padding(
                padding: EdgeInsets.symmetric(horizontal: horizontalPadding),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  spacing: 10,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Requests (3)',
                          style: GoogleFonts.inter(
                            color: Colors.white,
                            fontSize: headerSize,
                            fontWeight: FontWeight(700),
                          ),
                        ),
                        Text(
                          'View All',
                          style: GoogleFonts.inter(
                            color: Colors.white,
                            fontSize: 13,
                            fontWeight: FontWeight(400),
                          ),
                        ),
                      ],
                    ),
                    _friendReq('Django', '3 days', '10 Mutual Friends'),
                  ],
                ),
              ),
              Gap(10),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: horizontalPadding),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  spacing: 10,
                  children: [
                    Text(
                      'Friends',
                      style: GoogleFonts.inter(
                        color: Colors.white,
                        fontSize: headerSize,
                        fontWeight: FontWeight(700),
                      ),
                    ),
                    _friendModal('Charlie', '12 mutual friends', hasBottom: true),
                    _friendModal('NicoleCheatz', '1 mutual friend', hasBottom: true),
                    _friendModal('Adam', '5 mutual friends', hasBottom: true),
                    _friendModal('Charlie', '12 mutual friends', hasBottom: false),
                    Gap(20),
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

Widget _friendReq(String name, String date, String mutualCount) {
  return Container(
    height: 120,
    width: double.infinity,
    child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Container(
          height: 70,
          width: 70,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(35),
            color: Colors.white,
          ),
        ),
        Container(
          padding: EdgeInsets.symmetric(vertical: 6),
          width: 265,
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    name,
                    style: GoogleFonts.inter(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight(600),
                    ),
                  ),
                  Text(
                    date,
                    style: GoogleFonts.inter(
                      color: Colors.white.withValues(alpha: 0.7),
                      fontSize: 10,
                    ),
                  ),
                ],
              ),
              Row(
                spacing: 5,
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Text(
                    mutualCount,
                    style: GoogleFonts.inter(
                      color: Colors.white.withValues(alpha: 0.7),
                      fontSize: 11,
                    ),
                  ),

                  // temporary mutual friends avatar
                  Row(
                    spacing: 1,
                    children: [
                      Container(
                        height: 10,
                        width: 10,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(5),
                        ),
                      ),
                      Container(
                        height: 10,
                        width: 10,
                        decoration: BoxDecoration(
                          color: Colors.red,
                          borderRadius: BorderRadius.circular(5),
                        ),
                      ),
                      Container(
                        height: 10,
                        width: 10,
                        decoration: BoxDecoration(
                          color: Colors.green,
                          borderRadius: BorderRadius.circular(5),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              Gap(7),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  Container(
                    height: 47,
                    width: 110,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Text(
                          'Accept',
                          style: GoogleFonts.leagueSpartan(
                            color: Color.fromRGBO(0, 15, 34, 1),
                            fontSize: 20,
                            fontWeight: FontWeight(700),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Container(
                    height: 50,
                    width: 110,
                    decoration: BoxDecoration(
                      color: Colors.black.withValues(alpha: 0.47),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Text(
                          'Remove',
                          style: GoogleFonts.leagueSpartan(
                            color: Colors.white.withAlpha(200),
                            fontSize: 18,
                            fontWeight: FontWeight(700),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    ),
  );
}

Widget _friendModal(String name, String mutualCount, {required bool hasBottom}) {
  return Container(
    width: double.infinity,
    height: 115,
    decoration: BoxDecoration(
      border: Border(
        bottom: BorderSide(color: Colors.white.withAlpha(150), width: hasBottom ? 1 : 0),
      ),
    ),
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Container(
          height: 65,
          width: 65,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(32.5),
          ),
        ),
        Container(
          width: 190,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                name,
                style: GoogleFonts.inter(
                  color: Colors.white,
                  fontSize: 20,
                  fontWeight: FontWeight(600),
                ),
              ),
              Text(
                mutualCount,
                style: GoogleFonts.inter(
                  color: Colors.white.withAlpha(200),
                  fontSize: 12,
                ),
              ),
            ],
          ),
        ),
        Container(
          width: 40,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                '...',
                style: GoogleFonts.inter(color: Colors.white, fontSize: 20),
              ),
            ],
          ),
        ),
      ],
    ),
  );
}
