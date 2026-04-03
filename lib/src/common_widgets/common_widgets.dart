import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:go_router/go_router.dart';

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

class NavItem {
  final String route;
  final String iconAsset;
  const NavItem(this.route, this.iconAsset);
}

class Navbar extends StatelessWidget {
  const Navbar({super.key});

  static const items = [
    NavItem('/', 'assets/icons/home_icon.svg'),
    NavItem('/calendar', 'assets/icons/calendar_icon.svg'),
    NavItem('/ranking', 'assets/icons/socials_icon.svg'),
    NavItem('/profile', 'assets/icons/profile_icon.svg'),
  ];

  int _indexFromLocation(String location) {
    final i = items.indexWhere((e) => location == e.route || location.startsWith('${e.route}/'));
    return i < 0 ? 0 : i;
  }

  @override
  Widget build(BuildContext context) {
    final location = GoRouterState.of(context).uri.path;
    final activeIndex = _indexFromLocation(location);

    return LayoutBuilder(
      builder: (context, constraints) {
        final itemWidth = constraints.maxWidth / items.length;
        final highlightWidth = itemWidth * 0.72;
        final highlightHeight = 46.0;
        final left = activeIndex * itemWidth + (itemWidth - highlightWidth) / 2;
        final top = (60 - highlightHeight) / 2;

        return SizedBox(
          height: 60,
          child: Stack(
            children: [
              Container(
                decoration: BoxDecoration(
                  color: const Color(0xFF000F22),
                  borderRadius: BorderRadius.circular(25),
                ),
              ),
              AnimatedPositioned(
                duration: const Duration(milliseconds: 220),
                curve: Curves.easeOutCubic,
                left: left,
                top: top,
                child: Container(
                  width: highlightWidth,
                  height: highlightHeight,
                  decoration: const BoxDecoration(
                    color: Color(0xFF052355),
                    borderRadius: BorderRadius.all(Radius.circular(20))
                  ),
                ),
              ),
              Row(
                children: List.generate(items.length, (i) {
                  final item = items[i];
                  return Expanded(
                    child: Material(
                      color: Colors.transparent,
                      child: InkWell(
                        borderRadius: BorderRadius.circular(24),
                        onTap: () => context.go(item.route),
                        child: Center(
                          child: SizedBox(
                            width: 24,
                            height: 24,
                            child: SvgPicture.asset(item.iconAsset),
                          ),
                        ),
                      ),
                    ),
                  );
                }),
              ),
            ],
          ),
        );
      },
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
  final VoidCallback? onTap;

  const TimerWidget({
    super.key,
    required this.text,
    required this.time,
    required this.color,
    this.onTap,
  });

// ...existing code...
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: EdgeInsets.all(5),
        width: 160,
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
                width: 70,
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
      ),
    );
  }
}

