import 'package:flutter/material.dart';
import 'package:dots/src/common_widgets/common_widgets.dart';
import 'package:gap/gap.dart';
import 'package:google_fonts/google_fonts.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: AppGradientBackground(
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
                          style: GoogleFonts.inter(
                            color: Colors.white
                          ),
                        ),
                        Gap(10),
                        Text(
                          '·',
                          style: GoogleFonts.inter(
                            color: Colors.white
                          )
                        ),
                        Gap(10),
                        Text(
                          '3 following',
                          style: GoogleFonts.inter(
                            color: Colors.white
                          )
                        ),

                      ],
                    )
                  ],
                ),
              ],
            ),
            Gap(31),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  'Activies',
                  style: GoogleFonts.inter(
                    color: Color.fromRGBO(255, 255, 255, 0.5),
                    fontSize: 16,
                  ),
                ),
                Gap(15),
                Container(
                decoration: BoxDecoration(
                  border: Border(
                    bottom: BorderSide(
                      color: Colors.white,
                      width: 2.0,
                    ),
                  ),
                ),
                child: Text(
                  'Statistics',
                  style: GoogleFonts.inter(
                    color: Colors.white,
                    fontSize: 16,
                  ),
                ),
                ),
                Gap(15),
                Text(
                  'Friends',
                  style: GoogleFonts.inter(
                    color: Color.fromRGBO(255, 255, 255, 0.5),
                    fontSize: 16,
                  ),
                ),
                Gap(50),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
