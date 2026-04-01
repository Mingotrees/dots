import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'picker_wheel.dart';

class MonthYearPickerDialog extends StatefulWidget {
  const MonthYearPickerDialog({
    super.key,
    required this.initialYear,
    required this.initialMonth,
  });

  final int initialYear;
  final int initialMonth;

  static Future<DateTime?> show({
    required BuildContext context,
    required int initialYear,
    required int initialMonth,
  }) {
    return showDialog<DateTime>(
      context: context,
      barrierDismissible: true,
      barrierColor: const Color.fromARGB(85, 0, 0, 0),
      builder: (dialogContext) {
        return MonthYearPickerDialog(
          initialYear: initialYear,
          initialMonth: initialMonth,
        );
      },
    );
  }

  @override
  State<MonthYearPickerDialog> createState() => _MonthYearPickerDialogState();
}

class _MonthYearPickerDialogState extends State<MonthYearPickerDialog> {
  static const _months = [
    '',
    'JANUARY',
    'FEBRUARY',
    'MARCH',
    'APRIL',
    'MAY',
    'JUNE',
    'JULY',
    'AUGUST',
    'SEPTEMBER',
    'OCTOBER',
    'NOVEMBER',
    'DECEMBER',
  ];

  late final List<int> _years;
  late int _selectedYear;
  late int _selectedMonth;
  late final FixedExtentScrollController _monthController;
  late final FixedExtentScrollController _yearController;

  @override
  void initState() {
    super.initState();
    _years = List<int>.generate(101, (i) => widget.initialYear - 50 + i);
    _selectedYear = widget.initialYear;
    _selectedMonth = widget.initialMonth;
    _monthController = FixedExtentScrollController(
      initialItem: widget.initialMonth - 1,
    );
    _yearController = FixedExtentScrollController(
      initialItem: _years.indexOf(widget.initialYear),
    );
  }

  @override
  void dispose() {
    _monthController.dispose();
    _yearController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BackdropFilter(
      filter: ImageFilter.blur(sigmaX: 5, sigmaY: 5),
      child: Dialog(
        backgroundColor: const Color.fromARGB(0, 12, 54, 126),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        child: SizedBox(
          width: 320,
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const SizedBox(height: 16),
                Row(
                  children: [
                    Expanded(
                      child: PickerWheel(
                        controller: _monthController,
                        itemCount: 12,
                        onSelectedItemChanged: (index) {
                          setState(() => _selectedMonth = index + 1);
                        },
                        itemBuilder: (index) => _months[index + 1],
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: PickerWheel(
                        controller: _yearController,
                        itemCount: _years.length,
                        onSelectedItemChanged: (index) {
                          setState(() => _selectedYear = _years[index]);
                        },
                        itemBuilder: (index) => _years[index].toString(),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    TextButton(
                      onPressed: () => Navigator.of(context).pop(),
                      child: Text(
                        'Cancel',
                        style: GoogleFonts.inter(color: Colors.white70),
                      ),
                    ),
                    const SizedBox(width: 8),
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF1E69D2),
                        foregroundColor: Colors.white,
                      ),
                      onPressed: () {
                        Navigator.of(
                          context,
                        ).pop(DateTime(_selectedYear, _selectedMonth, 1));
                      },
                      child: Text(
                        'Done',
                        style: GoogleFonts.inter(fontWeight: FontWeight.w600),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
