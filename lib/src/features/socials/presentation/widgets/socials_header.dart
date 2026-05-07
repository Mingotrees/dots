import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:dots/src/common_widgets/common_widgets.dart';

class SocialsHeader extends StatelessWidget {
  const SocialsHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Logo(width: 52, height: 52),
        InkWell(
          borderRadius: BorderRadius.circular(20),
          onTap: () {
            // TODO: add search action
          },
          child: Padding(
            padding: const EdgeInsets.all(4),
            child: SvgPicture.asset(
              'assets/icons/search_icon.svg',
              width: 32,
              height: 32,
              fit: BoxFit.contain,
            ),
          ),
        ),
      ],
    );
  }
}
