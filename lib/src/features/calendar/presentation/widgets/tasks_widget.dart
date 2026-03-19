import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'package:dots/src/features/calendar/domain/entities/calendar_task.dart';

class TasksWidget extends StatelessWidget {
  const TasksWidget({
    super.key,
    required this.selectedDate,
    required this.tasks,
    this.isLoading = false,
    this.onToggleTask,
  });

  final DateTime selectedDate;
  final List<CalendarTask> tasks;
  final bool isLoading;
  final void Function(CalendarTask task, bool isCompleted)? onToggleTask;

  String _formatDate(DateTime date) {
    final month = date.month.toString().padLeft(2, '0');
    final day = date.day.toString().padLeft(2, '0');
    return '$month/$day/${date.year}';
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Tasks',
          style: GoogleFonts.inter(
            color: Colors.white,
            fontSize: 30,
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: 12),
        const _TaskTabs(),
        const SizedBox(height: 6),
        const SizedBox(height: 10),
        Container(
          padding: const EdgeInsets.fromLTRB(16, 12, 14, 12),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(14),
            gradient: const LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [Color(0xFF134FAF), Color(0xFF0C357E)],
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.28),
                blurRadius: 14,
                offset: const Offset(0, 10),
              ),
            ],
          ),
          child: Column(
            children: [
              if (isLoading)
                const Padding(
                  padding: EdgeInsets.symmetric(vertical: 24),
                  child: CircularProgressIndicator(strokeWidth: 2.2, color: Colors.white),
                ),
              if (!isLoading && tasks.isEmpty)
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 24),
                  child: Text(
                    'No tasks set for this date.',
                    style: GoogleFonts.inter(
                      color: const Color(0xFFD4E2F5),
                      fontSize: 15,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              for (final task in tasks)
                _TaskRow(
                  item: task,
                  onToggle: onToggleTask,
                ),
              const SizedBox(height: 10),
              const Align(
                alignment: Alignment.bottomRight,
                child: _AddTaskButton(),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _TaskTabs extends StatelessWidget {
  const _TaskTabs();

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 26, vertical: 8),
          decoration: const BoxDecoration(
            color: Color(0xFF1E69D2),
            borderRadius: BorderRadius.all(Radius.circular(10)),
          ),
          child: Text(
            'All',
            style: GoogleFonts.inter(
              color: Colors.white,
              fontSize: 16,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
        const SizedBox(width: 14),
        Text(
          'Completed',
          style: GoogleFonts.inter(
            color: const Color(0xFFCCDAEC),
            fontSize: 16,
            fontWeight: FontWeight.w500,
          ),
        ),
        const SizedBox(width: 16),
        const Icon(Icons.add, size: 18, color: Colors.white),
        const SizedBox(width: 4),
        Text(
          'New List',
          style: GoogleFonts.inter(
            color: const Color(0xFFDDE7F5),
            fontSize: 15,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }
}

class _TaskRow extends StatelessWidget {
  final CalendarTask item;
  final void Function(CalendarTask task, bool isCompleted)? onToggle;

  const _TaskRow({required this.item, this.onToggle});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 13),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item.title,
                  style: GoogleFonts.inter(
                    color: Colors.white,
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Text(
                  item.subtitle,
                  style: GoogleFonts.inter(
                    color: const Color(0xFFD4E2F5),
                    fontSize: 14,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ],
            ),
          ),
          InkWell(
            onTap: onToggle == null ? null : () => onToggle!(item, !item.isCompleted),
            borderRadius: BorderRadius.circular(20),
            child: Container(
              width: 20,
              height: 20,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: Colors.white, width: 2),
                color: item.isCompleted ? Colors.white : Colors.transparent,
              ),
              child: item.isCompleted
                  ? const Icon(Icons.check, color: Color(0xFF0C357E), size: 14)
                  : null,
            ),
          ),
        ],
      ),
    );
  }
}

class _AddTaskButton extends StatelessWidget {
  const _AddTaskButton();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 40,
      height: 40,
      decoration: BoxDecoration(
        color: const Color(0xFF0C50A4),
        shape: BoxShape.circle,
        border: Border.all(color: const Color(0xFF2B8BE8), width: 2),
      ),
      child: const Icon(Icons.add, color: Colors.white, size: 24),
    );
  }
}