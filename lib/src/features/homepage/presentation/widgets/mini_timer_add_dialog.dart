import 'package:dots/src/features/homepage/presentation/widgets/mini_timer_models.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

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
  late Duration _pickedDuration;
  late Color _pickedColor;

  @override
  void initState() {
    super.initState();
    _pickedDuration = const Duration(minutes: 30);
    _pickedColor = widget.defaultColor;
  }

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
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
            SizedBox(
              height: 160,
              child: CupertinoTimerPicker(
                mode: CupertinoTimerPickerMode.hms,
                initialTimerDuration: _pickedDuration,
                onTimerDurationChanged: (duration) {
                  setState(() {
                    _pickedDuration = duration;
                  });
                },
              ),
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
          child: const Text('Cancel'),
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
          child: const Text('Save'),
        ),
      ],
    );
  }
}
