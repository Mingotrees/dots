import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';

class AppGradientBackground extends StatelessWidget {
  final Widget child;
  final int backgroundType;

  const AppGradientBackground({
    required this.child,
    this.backgroundType = 1,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox.expand( 
      child: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: switch(backgroundType){  
              2 => const [
                    Color(0xFF000F22),
                    Color(0xFF001A3C),
                    Color(0xFF002555),
                    Color(0xFF003C88),
                  ],
              3 => const [
                    Color(0xFF000F22),
                    Color(0xFF000F22),
                  ],
              4 => const [
                    Color(0xFF000F22),
                    Color(0xFF000F22),
                    Color(0xFF002555),
                    Color(0xFF000F22),
                    Color(0xFF000F22),
                  ],
              _ => const [
                    Color(0xFF003C88),
                    Color(0xFF002555),
                    Color(0xFF001A3C),
                    Color(0xFF000F22),
                  ],
            },
          ),
        ),
        child: child,
      ),
    );
  }
}

class Logo extends StatelessWidget {
  const Logo({super.key, this.width = 140, this.height = 140});

  final double width;
  final double height;

  @override
  Widget build(BuildContext context) {
    return SvgPicture.asset(
      'assets/icons/dots_logo.svg',
      width: width,
      height: height,
    );
  }
}

class Header extends StatelessWidget {
  final double topPadding;
  final double bottomPadding;

  const Header({ 
    super.key,
    this.topPadding = 0,
    this.bottomPadding = 0
  });

  @override
  Widget build(BuildContext context){
    return Container(
      padding: EdgeInsets.fromLTRB(0, topPadding, 0, bottomPadding),
      width: double.infinity,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Logo(width: 55, height: 55,),
          Text(
            "dots.",
            style: GoogleFonts.leagueSpartan(
              color: Colors.white,
              fontSize: 40,
              fontWeight: FontWeight.bold,
              letterSpacing: 2.0
            )
          )
        ], 
      )
    );
  }
}


class TimerWidget extends StatelessWidget {
  final String text;
  final String time;
  final Color color;

  const TimerWidget({
    super.key,
    required this.text,
    required this.time,
    required this.color,
  });

// ...existing code...
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.all(5),
      width: MediaQuery.of(context).size.width * 0.40,
      height: 75,
      padding: EdgeInsets.symmetric(horizontal: 10, vertical: 10),
      decoration: BoxDecoration(
        color: Color(0xff000F22),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
          spacing: 5,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Container(
              width: 10,
              height: 10,
              decoration: BoxDecoration(
                color: color,
                borderRadius: BorderRadius.circular(20),
              ),
            ),
            
            SizedBox(
              width: 80,
              child: Text(
                text,
                style: GoogleFonts.inter(color: Colors.white, fontSize: 16),
                softWrap: true,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ),

            Text(
              '|',
              style: GoogleFonts.inter(color: Colors.white, fontSize: 30),
            ),

            Expanded(
              child: Text(
                softWrap: true,
                time,
                textAlign: TextAlign.center,
                style: GoogleFonts.leagueSpartan(
                  color: Colors.white,
                  fontSize: 15,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ),
          ],
        ),
      );
  }
}