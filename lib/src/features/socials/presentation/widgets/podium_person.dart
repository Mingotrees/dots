import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';

class PodiumPerson extends StatefulWidget {
  final String name;
  final int days;
  final int hours;
  final double barHeight;
  final Color barColor;
  final String astronautAsset;
  final double floatDistance;
  final int durationMs;

  const PodiumPerson({
    super.key,
    required this.name,
    required this.days,
    required this.hours,
    required this.barHeight,
    required this.barColor,
    required this.astronautAsset,
    this.floatDistance = 10,
    this.durationMs = 1800,
  });

  @override
  State<PodiumPerson> createState() => _PodiumPersonState();
}

class _PodiumPersonState extends State<PodiumPerson>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _floatAnimation;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: Duration(milliseconds: widget.durationMs),
    )..repeat(reverse: true);

    _floatAnimation = Tween<double>(
      begin: 0,
      end: -widget.floatDistance,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeInOut));
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        SizedBox(
          height: 190,
          child: Stack(
            alignment: Alignment.topCenter,
            clipBehavior: Clip.none,
            children: [
              AnimatedBuilder(
                animation: _floatAnimation,
                builder: (context, child) {
                  return Transform.translate(
                    offset: Offset(0, _floatAnimation.value),
                    child: child,
                  );
                },
                child: SvgPicture.asset(
                  widget.astronautAsset,
                  width: 125,
                  height: 125,
                  fit: BoxFit.contain,
                ),
              ),
              Positioned(
                bottom: 4,
                child: Column(
                  children: [
                    Text(
                      widget.name,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 13,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const Gap(2),
                    Text(
                      '${widget.days} days',
                      style: const TextStyle(
                        color: Colors.white70,
                        fontSize: 11,
                      ),
                    ),
                    Text(
                      '${widget.hours} hours',
                      style: const TextStyle(
                        color: Colors.white60,
                        fontSize: 10,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        Container(
          width: double.infinity,
          height: widget.barHeight,
          decoration: BoxDecoration(
            color: widget.barColor,
            borderRadius: BorderRadius.circular(28),
          ),
        ),
      ],
    );
  }
}
