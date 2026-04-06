import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class PickerWheel extends StatelessWidget {
  const PickerWheel({
    super.key,
    required this.controller,
    required this.itemCount,
    required this.onSelectedItemChanged,
    required this.itemBuilder,
  });

  final FixedExtentScrollController controller;
  final int itemCount;
  final ValueChanged<int> onSelectedItemChanged;
  final String Function(int index) itemBuilder;

  static const double _wheelHeight = 180;
  static const double _itemExtent = 36;

  @override
  Widget build(BuildContext context) {
    final centerY = _wheelHeight / 2;
    final topLineY = centerY - (_itemExtent / 2);
    final bottomLineY = centerY + (_itemExtent / 2);

    return SizedBox(
      height: _wheelHeight,
      child: Stack(
        children: [
          ListWheelScrollView.useDelegate(
            controller: controller,
            itemExtent: _itemExtent,
            physics: const FixedExtentScrollPhysics(),
            onSelectedItemChanged: onSelectedItemChanged,
            perspective: 0.003,
            childDelegate: ListWheelChildBuilderDelegate(
              childCount: itemCount,
              builder: (context, index) {
                return Center(
                  child: Text(
                    itemBuilder(index),
                    style: GoogleFonts.inter(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                );
              },
            ),
          ),
          IgnorePointer(
            child: Stack(
              children: [
                Positioned(
                  top: topLineY,
                  left: 0,
                  right: 0,
                  child: Container(
                    height: 1.5,
                    color: Colors.white.withValues(alpha: 0.35),
                  ),
                ),
                Positioned(
                  top: bottomLineY,
                  left: 0,
                  right: 0,
                  child: Container(
                    height: 1.5,
                    color: Colors.white.withValues(alpha: 0.35),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
