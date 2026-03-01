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