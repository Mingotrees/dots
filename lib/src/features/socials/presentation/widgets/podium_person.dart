import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';

class PodiumPerson extends StatelessWidget {
  final String name;
  final int days;
  final int hours;
  final double barHeight;
  final Color barColor;
  final String astronautAsset;

  const PodiumPerson({
    super.key,
    required this.name,
    required this.days,
    required this.hours,
    required this.barHeight,
    required this.barColor,
    required this.astronautAsset,
  });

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
              Positioned(
                top: 0,
                child: SvgPicture.asset(
                  astronautAsset,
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
                      name,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 13,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const Gap(2),
                    Text(
                      '$days days',
                      style: TextStyle(color: Colors.white70, fontSize: 11),
                    ),
                    Text(
                      '$hours hours',
                      style: TextStyle(color: Colors.white60, fontSize: 10),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        Container(
          width: double.infinity,
          height: barHeight,
          decoration: BoxDecoration(
            color: barColor,
            borderRadius: BorderRadius.circular(28),
          ),
        ),
      ],
    );
  }
}
