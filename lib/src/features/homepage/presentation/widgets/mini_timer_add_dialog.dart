import 'package:dots/src/features/homepage/presentation/widgets/mini_timer_models.dart';
import 'package:dots/src/features/homepage/presentation/widgets/mini_timer_duration_picker.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class MiniTimerAddDialog extends StatefulWidget {
  const MiniTimerAddDialog({
    super.key,
    required this.timerColors,
    required this.defaultColor,
  });

  final List<Color> timerColors;
  final Color defaultColor;

  @override
  State<MiniTimerAddDialog> createState() => _MiniTimerAddDialogState();
}

class _MiniTimerAddDialogState extends State<MiniTimerAddDialog> {
  final TextEditingController _nameController = TextEditingController();
  late int _pickedHours;
  late int _pickedMinutes;
  late int _pickedSeconds;
  late Color _pickedColor;

  late final FixedExtentScrollController _hoursController;
  late final FixedExtentScrollController _minutesController;
  late final FixedExtentScrollController _secondsController;

  @override
  void initState() {
    super.initState();
    const initialDuration = Duration(minutes: 30);
    _pickedHours = initialDuration.inHours;
    _pickedMinutes = initialDuration.inMinutes % 60;
    _pickedSeconds = initialDuration.inSeconds % 60;
    _pickedColor = widget.defaultColor;

    _hoursController = FixedExtentScrollController(initialItem: _pickedHours);
    _minutesController = FixedExtentScrollController(initialItem: _pickedMinutes);
    _secondsController = FixedExtentScrollController(initialItem: _pickedSeconds);
  }

  @override
  void dispose() {
    _nameController.dispose();
    _hoursController.dispose();
    _minutesController.dispose();
    _secondsController.dispose();
    super.dispose();
  }

  Duration get _pickedDuration => Duration(
    hours: _pickedHours,
    minutes: _pickedMinutes,
    seconds: _pickedSeconds,
  );

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      backgroundColor: Colors.black87,
      contentTextStyle: TextStyle(color: Colors.white),
      titleTextStyle: TextStyle(color: Colors.white),
      title: const Text('Add Timer'),
      content: SizedBox(
        width: 340,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: _nameController,
              decoration: const InputDecoration(labelText: 'Timer name'),
              textInputAction: TextInputAction.done,
            ),
            const SizedBox(height: 12),
            const Align(
              alignment: Alignment.centerLeft,
              child: Text('Duration (hr:min:sec)'),
            ),
            const SizedBox(height: 8),
            MiniTimerDurationPicker(
              hoursController: _hoursController,
              minutesController: _minutesController,
              secondsController: _secondsController,
              onHoursChanged: (value) {
                setState(() {
                  _pickedHours = value;
                });
              },
              onMinutesChanged: (value) {
                setState(() {
                  _pickedMinutes = value;
                });
              },
              onSecondsChanged: (value) {
                setState(() {
                  _pickedSeconds = value;
                });
              },
            ),
            const SizedBox(height: 12),
            const Align(alignment: Alignment.centerLeft, child: Text('Color')),
            const SizedBox(height: 8),
            Wrap(
              spacing: 10,
              runSpacing: 10,
              children: widget.timerColors.map((color) {
                final isSelected = color == _pickedColor;
                return GestureDetector(
                  onTap: () {
                    setState(() {
                      _pickedColor = color;
                    });
                  },
                  child: Container(
                    width: 28,
                    height: 28,
                    decoration: BoxDecoration(
                      color: color,
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: isSelected ? Colors.black : Colors.transparent,
                        width: 2,
                      ),
                    ),
                  ),
                );
              }).toList(),
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text('Cancel',
            style: GoogleFonts.inter(
              color: Color.fromRGBO(255, 255, 255, 0.5)
            ),  
          ),
        ),
        FilledButton(
          onPressed: () {
            final name = _nameController.text.trim();
            final seconds = _pickedDuration.inSeconds;
            if (name.isEmpty || seconds <= 0) {
              return;
            }
            Navigator.of(context).pop(
              AddTimerFormResult(
                name: name,
                durationSeconds: seconds,
                color: _pickedColor,
              ),
            );
          },
          child: Text('Save'),
        ),
      ],
    );
  }
}
