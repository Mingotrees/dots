import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';
import 'socials_header.dart';

class SocialsEmptyView extends StatelessWidget {
  const SocialsEmptyView({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(24, 20, 24, 110),
      children: [
        const SocialsHeader(),
        const Gap(80),
        Center(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 32),
            child: Column(
              children: [
                SvgPicture.asset(
                  'assets/icons/planet_sad.svg',
                  width: 220,
                  height: 220,
                ),
                const Gap(28),
                const Text(
                  "You don’t have any friends yet.",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 17,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const Gap(10),
                Text(
                  "Add them and you will see\nthem here!",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Colors.white54,
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
