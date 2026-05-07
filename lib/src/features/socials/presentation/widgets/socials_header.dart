import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:dots/src/common_widgets/common_widgets.dart';

import 'socials_search_modal.dart';

class SocialsHeader extends StatelessWidget {
  const SocialsHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Logo(width: 65, height: 65),
        InkWell(
          borderRadius: BorderRadius.circular(20),
          onTap: () {
            showGeneralDialog(
              context: context,
              barrierLabel: 'Search Friends',
              barrierDismissible: true,
              barrierColor: Colors.transparent,
              pageBuilder: (context, animation, secondaryAnimation) {
                return BackdropFilter(
                  filter: ImageFilter.blur(sigmaX: 8, sigmaY: 8),
                  child: Container(
                    color: Colors.black.withOpacity(0.35),
                    child: const SafeArea(child: SocialsSearchModal()),
                  ),
                );
              },
            );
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
