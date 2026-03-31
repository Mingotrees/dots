import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:google_fonts/google_fonts.dart';

class CalendarWidget extends StatelessWidget {
  const CalendarWidget({
    super.key,
    required this.displayedMonth,
    required this.selectedDate,
    required this.taskDateKeys,
    required this.onDateSelected,
    required this.onMonthChanged,
  });

  final DateTime displayedMonth;
  final DateTime selectedDate;
  final Set<String> taskDateKeys;
  final ValueChanged<DateTime> onDateSelected;
  final ValueChanged<DateTime> onMonthChanged;

  static const _weekdays = ['S', 'M', 'T', 'W', 'TH', 'F', 'S'];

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

  bool _sameDay(DateTime a, DateTime b) {
    return a.year == b.year && a.month == b.month && a.day == b.day;
  }

  String _dateKeyFromDate(DateTime date) {
    final year = date.year.toString().padLeft(4, '0');
    final month = date.month.toString().padLeft(2, '0');
    final day = date.day.toString().padLeft(2, '0');
    return '$year-$month-$day';
  }

  List<_CalendarCellData> _buildCells(DateTime monthDate) {
    final month = DateTime(monthDate.year, monthDate.month, 1);
    final nextMonth = DateTime(month.year, month.month + 1, 1);
    final previousMonth = DateTime(month.year, month.month - 1, 1);
    final daysInMonth = DateTime(month.year, month.month + 1, 0).day;
    final daysInPreviousMonth = DateTime(month.year, month.month, 0).day;

    final leading = month.weekday % 7;
    final cells = <_CalendarCellData>[];

    for (int i = 0; i < leading; i++) {
      final day = daysInPreviousMonth - leading + i + 1;
      final date = DateTime(previousMonth.year, previousMonth.month, day);
      cells.add(
        _CalendarCellData(
          date: date,
          muted: true,
          hasDot: taskDateKeys.contains(_dateKeyFromDate(date)),
        ),
      );
    }

    for (int day = 1; day <= daysInMonth; day++) {
      final date = DateTime(month.year, month.month, day);
      cells.add(
        _CalendarCellData(
          date: date,
          hasDot: taskDateKeys.contains(_dateKeyFromDate(date)),
        ),
      );
    }

    while (cells.length % 7 != 0) {
      final day = cells.length - (leading + daysInMonth) + 1;
      final date = DateTime(nextMonth.year, nextMonth.month, day);
      cells.add(
        _CalendarCellData(
          date: date,
          muted: true,
          hasDot: taskDateKeys.contains(_dateKeyFromDate(date)),
        ),
      );
    }

    return cells;
  }

  Future<void> _showMonthYearPicker(BuildContext context) async {
    final initialYear = displayedMonth.year;
    final initialMonth = displayedMonth.month;
    final years = List<int>.generate(101, (i) => initialYear - 50 + i);
    var selectedYear = initialYear;
    var selectedMonth = initialMonth;
    final monthController = FixedExtentScrollController(initialItem: initialMonth - 1);
    final yearController = FixedExtentScrollController(
      initialItem: years.indexOf(initialYear),
    );

    await showDialog<void>(
      context: context,
      barrierDismissible: true,
      barrierColor: Colors.black54,
      builder: (dialogContext) {
        return Dialog(
          backgroundColor: const Color.fromARGB(0, 12, 54, 126),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          child: StatefulBuilder(
            builder: (context, setState) {
              return SizedBox(
                width: 320,
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      // Text(
                      //   'Select month and year',
                      //   style: GoogleFonts.inter(
                      //     color: Colors.white,
                      //     fontSize: 16,
                      //     fontWeight: FontWeight.w600,
                      //   ),
                      // ),
                      const SizedBox(height: 16),
                      Row(
                        children: [
                          Expanded(
                            child: _PickerWheel(
                              controller: monthController,
                              itemCount: 12,
                              onSelectedItemChanged: (index) {
                                setState(() => selectedMonth = index + 1);
                              },
                              itemBuilder: (index) => _months[index + 1],
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: _PickerWheel(
                              controller: yearController,
                              itemCount: years.length,
                              onSelectedItemChanged: (index) {
                                setState(() => selectedYear = years[index]);
                              },
                              itemBuilder: (index) => years[index].toString(),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          TextButton(
                            onPressed: () => Navigator.of(dialogContext).pop(),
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
                              Navigator.of(dialogContext).pop();
                              onMonthChanged(DateTime(selectedYear, selectedMonth, 1));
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
              );
            },
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final cells = _buildCells(displayedMonth);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            InkWell(
              onTap: () => _showMonthYearPicker(context),
              child: Text(
                '${displayedMonth.year}',
                style: GoogleFonts.inter(
                  color: Colors.white,
                  fontSize: 30,
                  fontWeight: FontWeight.w700,
                  letterSpacing: -1.2,
                ),
              ),
            ),
            const SizedBox(width: 8),
            InkWell(
              onTap: () => _showMonthYearPicker(context),
              child: Text(
                _months[displayedMonth.month],
                style: GoogleFonts.inter(
                  color: const Color(0xFF7C8FA8),
                  fontSize: 30,
                  fontWeight: FontWeight.w300,
                  letterSpacing: 1.0,
                ),
              ),
            ),
          ],
        ),
        Gap(12),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: _weekdays
              .map(
                (day) => SizedBox(
                  width: 36,
                  child: Text(
                    day,
                    textAlign: TextAlign.center,
                    style: GoogleFonts.inter(
                      color: const Color(0xFF9BB0C6),
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              )
              .toList(),
        ),
        Gap(8),
        GridView.builder(
          itemCount: cells.length,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 7,

            mainAxisExtent: 56,
          ),
          itemBuilder: (context, index) {
            final data = cells[index];
            return _CalendarCell(
              data: data,
              isSelected: _sameDay(data.date, selectedDate),
              onTap: () => onDateSelected(data.date),
            );
          },
        ),
      ],
    );
  }
}

class _PickerWheel extends StatelessWidget {
  const _PickerWheel({
    required this.controller,
    required this.itemCount,
    required this.onSelectedItemChanged,
    required this.itemBuilder,
  });

  final FixedExtentScrollController controller;
  final int itemCount;
  final ValueChanged<int> onSelectedItemChanged;
  final String Function(int index) itemBuilder;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 180,
      child: ListWheelScrollView.useDelegate(
        controller: controller,
        itemExtent: 36,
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
    );
  }
}

class _CalendarCellData {
  final DateTime date;
  final bool muted;
  final bool hasDot;

  const _CalendarCellData({
    required this.date,
    this.muted = false,
    this.hasDot = false,
  });
}

class _CalendarCell extends StatelessWidget {
  const _CalendarCell({
    required this.data,
    required this.isSelected,
    required this.onTap,
  });

  final _CalendarCellData data;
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
                    children: [
                      _MiniDot(),
                    ],
                  )
                : null,
          ),
        ],
      ),
    );
  }
}

class _MiniDot extends StatelessWidget {
  const _MiniDot();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 3.5,
      height: 3.5,
      decoration: const BoxDecoration(
        color: Color(0xFFD7DFEA),
        shape: BoxShape.circle,
      ),
    );
  }
}