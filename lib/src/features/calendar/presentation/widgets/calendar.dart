import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:google_fonts/google_fonts.dart';

import 'calendar_cell.dart';
import 'month_year_picker_dialog.dart';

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

  List<CalendarCellData> _buildCells(DateTime monthDate) {
    final month = DateTime(monthDate.year, monthDate.month, 1);
    final nextMonth = DateTime(month.year, month.month + 1, 1);
    final previousMonth = DateTime(month.year, month.month - 1, 1);
    final daysInMonth = DateTime(month.year, month.month + 1, 0).day;
    final daysInPreviousMonth = DateTime(month.year, month.month, 0).day;

    final leading = month.weekday % 7;
    final cells = <CalendarCellData>[];

    for (int i = 0; i < leading; i++) {
      final day = daysInPreviousMonth - leading + i + 1;
      final date = DateTime(previousMonth.year, previousMonth.month, day);
      cells.add(
        CalendarCellData(
          date: date,
          muted: true,
          hasDot: taskDateKeys.contains(_dateKeyFromDate(date)),
        ),
      );
    }

    for (int day = 1; day <= daysInMonth; day++) {
      final date = DateTime(month.year, month.month, day);
      cells.add(
        CalendarCellData(
          date: date,
          hasDot: taskDateKeys.contains(_dateKeyFromDate(date)),
        ),
      );
    }

    while (cells.length % 7 != 0) {
      final day = cells.length - (leading + daysInMonth) + 1;
      final date = DateTime(nextMonth.year, nextMonth.month, day);
      cells.add(
        CalendarCellData(
          date: date,
          muted: true,
          hasDot: taskDateKeys.contains(_dateKeyFromDate(date)),
        ),
      );
    }

    return cells;
  }

  Future<void> _showMonthYearPicker(BuildContext context) async {
    final result = await MonthYearPickerDialog.show(
      context: context,
      initialYear: displayedMonth.year,
      initialMonth: displayedMonth.month,
    );

    if (result != null) {
      onMonthChanged(DateTime(result.year, result.month, 1));
    }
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
        const Gap(12),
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
        const Gap(8),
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
            return CalendarCell(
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
