import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'mini_dot.dart';

class CalendarCellData {
  final DateTime date;
  final bool muted;
  final bool hasDot;

  const CalendarCellData({
    required this.date,
    this.muted = false,
    this.hasDot = false,
  });
}

class CalendarCell extends StatelessWidget {
  const CalendarCell({
    super.key,
    required this.data,
    required this.isSelected,
    required this.onTap,
  });

  final CalendarCellData data;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final textColor = data.muted ? const Color(0xFF4B6783) : Colors.white;

    return InkWell(
      borderRadius: const BorderRadius.all(Radius.circular(20)),
      onTap: onTap,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            width: 46,
            height: 34,
            decoration: BoxDecoration(
              color: isSelected ? const Color(0xFF1E69D2) : Colors.transparent,
              borderRadius: const BorderRadius.all(Radius.circular(20)),
            ),
            alignment: Alignment.center,
            child: Text(
              '${data.date.day}',
              style: GoogleFonts.inter(
                color: textColor,
                fontSize: 19,
                fontWeight: FontWeight.w700,
                height: 1,
              ),
            ),
          ),
          const SizedBox(height: 2),
          SizedBox(
            height: 6,
            child: data.hasDot
                ? const Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [MiniDot()],
                  )
                : null,
          ),
        ],
      ),
    );
  }
}
