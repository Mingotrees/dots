import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class MoreTimerButton extends StatelessWidget {
  final double? width;
  final EdgeInsetsGeometry margin;

  const MoreTimerButton({
    super.key,
    this.width,
    this.margin = const EdgeInsets.all(5),
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: margin,
      width: width ?? MediaQuery.of(context).size.width * 0.40,
      height: 75,
      padding: EdgeInsets.symmetric(horizontal: 10, vertical: 10),
      decoration: BoxDecoration(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(width: 3, color: Color(0xff000F22)),
      ),
      child: Row(
        spacing: 5,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            flex: 1,
            child: Text(
              textAlign: TextAlign.center,
              "More...",
              style: GoogleFonts.inter(color: Colors.white, fontSize: 16),
              softWrap: true,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }
}
