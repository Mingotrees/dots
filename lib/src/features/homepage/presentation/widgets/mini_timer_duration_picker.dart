import 'package:flutter/material.dart';

class MiniTimerDurationPicker extends StatelessWidget {
  const MiniTimerDurationPicker({
    super.key,
    required this.hoursController,
    required this.minutesController,
    required this.secondsController,
    required this.onHoursChanged,
    required this.onMinutesChanged,
    required this.onSecondsChanged,
  });

  final FixedExtentScrollController hoursController;
  final FixedExtentScrollController minutesController;
  final FixedExtentScrollController secondsController;
  final ValueChanged<int> onHoursChanged;
  final ValueChanged<int> onMinutesChanged;
  final ValueChanged<int> onSecondsChanged;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 170,
      width: double.infinity,
      child: Row(
        children: [
          Expanded(
            child: _NumberWheel(
              controller: hoursController,
              itemCount: 24,
              onChanged: onHoursChanged,
            ),
          ),
          const Text(':', style: TextStyle(fontSize: 22)),
          Expanded(
            child: _NumberWheel(
              controller: minutesController,
              itemCount: 60,
              onChanged: onMinutesChanged,
            ),
          ),
          const Text(':', style: TextStyle(fontSize: 22)),
          Expanded(
            child: _NumberWheel(
              controller: secondsController,
              itemCount: 60,
              onChanged: onSecondsChanged,
            ),
          ),
        ],
      ),
    );
  }
}

class _NumberWheel extends StatelessWidget {
  const _NumberWheel({
    required this.controller,
    required this.itemCount,
    required this.onChanged,
  });

  final FixedExtentScrollController controller;
  final int itemCount;
  final ValueChanged<int> onChanged;

  @override
  Widget build(BuildContext context) {
    return ListWheelScrollView.useDelegate(
      controller: controller,
      itemExtent: 38,
      perspective: 0.003,
      diameterRatio: 1.6,
      physics: const FixedExtentScrollPhysics(),
      onSelectedItemChanged: onChanged,
      childDelegate: ListWheelChildBuilderDelegate(
        childCount: itemCount,
        builder: (context, index) {
          return Center(
            child: Text(
              index.toString().padLeft(2, '0'),
              style: TextStyle(
                color: Colors.white,
                fontSize: 20
              ),
            ),
          );
        },
      ),
    );
  }
}
