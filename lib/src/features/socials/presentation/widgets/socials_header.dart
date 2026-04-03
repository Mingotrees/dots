import 'package:flutter/material.dart';
import 'package:dots/src/common_widgets/common_widgets.dart';

class SocialsHeader extends StatelessWidget {
  const SocialsHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return const Row(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [Logo(width: 52, height: 52)],
    );
  }
}
