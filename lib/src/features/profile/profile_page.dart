import 'package:flutter/material.dart';
import 'package:dots/src/common_widgets/common_widgets.dart';
import 'package:gap/gap.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: AppGradientBackground(
        backgroundType: 2,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Gap(110),
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Gap(25),
                Container(
                  height: 74,
                  width: 74,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(50),
                  ),
                ),
                Gap(17),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'John Doe',
                      style: GoogleFonts.inter(
                        color: Colors.white,
                        fontSize: 28,
                        fontWeight: FontWeight(800),
                      ),
                    ),
                    Row(
                      children: [
                        Text(
                          '12 followers',
                          style: GoogleFonts.inter(color: Colors.white),
                        ),
                        Gap(10),
                        Text(
                          '·',
                          style: GoogleFonts.inter(color: Colors.white),
                        ),
                        Gap(10),
                        Text(
                          '3 following',
                          style: GoogleFonts.inter(color: Colors.white),
                        ),
                      ],
                    ),
                  ],
                ),
              ],
            ),
            Gap(31),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 40),
              child: Container(
                decoration: BoxDecoration(
                  border: Border(
                    bottom: BorderSide(
                      color: Color.fromRGBO(255, 255, 255, 0.5),
                      width: 2,
                    ),
                  ),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Text(
                      'Activies',
                      style: GoogleFonts.inter(
                        color: Color.fromRGBO(255, 255, 255, 0.5),
                        fontSize: 14,
                      ),
                    ),
                    Gap(15),
                    Container(
                      height: 27,
                      decoration: BoxDecoration(
                        border: Border(
                          bottom: BorderSide(color: Colors.white, width: 2.0),
                        ),
                      ),
                      child: Text(
                        'Statistics',
                        style: GoogleFonts.inter(
                          color: Colors.white,
                          fontSize: 14,
                        ),
                      ),
                    ),
                    Gap(15),
                    Text(
                      'Friends',
                      style: GoogleFonts.inter(
                        color: Color.fromRGBO(255, 255, 255, 0.5),
                        fontSize: 14,
                      ),
                    ),
                    Gap(50),
                  ],
                ),
              ),
            ),
            Gap(15),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 40),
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
                  GridView.count(
                    padding: EdgeInsets.all(0),
                    shrinkWrap: true,
                    physics: NeverScrollableScrollPhysics(),
                    crossAxisCount: 2,
                    crossAxisSpacing: 10,
                    mainAxisSpacing: 10,
                    childAspectRatio: 2.2,
                    children: [
                      Container(
                        padding: EdgeInsets.symmetric(horizontal: 10),
                        decoration: BoxDecoration(
                          color: Color.fromRGBO(0, 0, 0, 0.5),
                          borderRadius: BorderRadius.circular(14)
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            SvgPicture.asset(
                            'assets/profile/planet-streak-summary.svg',
                            height: 20,
                           
                            ),
                            Text(
                              'data',
                              style: GoogleFonts.inter(
                                color: Colors.white,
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
      ),
    );
  }
}
