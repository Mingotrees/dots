import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class ActionButton extends StatelessWidget {
  final String label;
  final Color backgroundColor;
  final Color textColor;
  final VoidCallback? onTap;
  final double width;
  final double height;
  final double borderRadius;
  final FontWeight weight;
  final double fontSize;

  const ActionButton({
    super.key,
    this.fontSize = 20,
    this.weight = FontWeight.w700,
    required this.label,
    required this.backgroundColor,
    required this.textColor,
    required this.onTap,
    required this.width,
    required this.height,
    this.borderRadius = 10,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: width,
        height: height,
        decoration: BoxDecoration(
          color: backgroundColor,
          borderRadius: BorderRadius.circular(borderRadius),
        ),
        child: Center(
          child: Text(
            label,
            style: GoogleFonts.leagueSpartan(
              color: textColor,
              fontSize: fontSize,
              fontWeight: weight,
            ),
          ),
        ),
      ),
    );
  }
}
