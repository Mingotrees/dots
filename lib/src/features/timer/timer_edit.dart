import 'package:flutter/material.dart';
import 'package:dots/src/common_widgets/common_widgets.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:gap/gap.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lucide_icons/lucide_icons.dart';

class TimerEdit extends StatelessWidget {
  const TimerEdit({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: AppGradientBackground(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 10, vertical: 20),
          child: Column(
            children: [
              Gap(100),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(LucideIcons.chevronUp, color: Colors.white, size: 60),
                  Gap(90),
                  Icon(LucideIcons.chevronUp, color: Colors.white, size: 60),
                ],
              ),
              Container(
                width: 300,
                decoration: BoxDecoration(
                  color: Color.fromRGBO(0, 0, 0, 0.3),
                  borderRadius: BorderRadius.circular(40),
                ),
                child: Padding(
                  padding: EdgeInsets.fromLTRB(20, 7, 20, 3),
                  child: Center(
                    child: Text(
                      '25:00',
                      style: GoogleFonts.leagueSpartan(
                        color: Colors.white,
                        fontWeight: FontWeight(700),
                        fontSize: 105,
                      ),
                    ),
                  ),
                ),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(LucideIcons.chevronDown, color: Colors.white, size: 60),
                  Gap(90),
                  Icon(LucideIcons.chevronDown, color: Colors.white, size: 60),
                ],
              ),
              Gap(34),
              Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  height: 15,
                  width: 15,
                  decoration: BoxDecoration(
                    color: Colors.green,
                    borderRadius: BorderRadius.circular(20),
                  ),
                ),
                Gap(16),
                Container(
                decoration: BoxDecoration(
          
                ),
                child: Text(
                  'Study Sesh',
                  style: GoogleFonts.inter(
                    color: Colors.white,
                    fontSize: 27,
                    fontWeight: FontWeight(400),
                  ),
                ),
                )
              ],
            ),
            Gap(58),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _button('finish', Color.fromRGBO(0, 48, 126, 1)),
                Gap(160),
                _button('done', Color.fromRGBO(0, 0, 0, 0.5))
              ],
            ),
            ],
          ),
        ),
      ),
    );
  }
}
Widget _button(String text, Color color){
  return Container(
    height: 47,
    width: 90,
    decoration: BoxDecoration(
      color: color,
      borderRadius: BorderRadius.circular(22),
    ),
    child: Center(
      child: Text(
        text,
        style: GoogleFonts.inter(
          color: Colors.white,
          fontWeight: FontWeight(300),
          fontSize: 14
        ),
      ),
    ),
  );
}