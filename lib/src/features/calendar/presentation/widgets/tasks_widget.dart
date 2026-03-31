import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:dots/src/routing/app_router.dart';

import 'package:dots/src/features/calendar/domain/entities/calendar_task.dart';

enum _TaskTab { all, completed }

class TasksWidget extends StatefulWidget {
  const TasksWidget({
    super.key,
    required this.selectedDate,
    required this.tasks,
    this.isLoading = false,
    this.onToggleTask,
    this.onAddTask,
  });

  final DateTime selectedDate;
  final List<CalendarTask> tasks;
  final bool isLoading;
  final void Function(CalendarTask task, bool isCompleted)? onToggleTask;
  final Future<void> Function(String title, String subtitle)? onAddTask;

  @override
  State<TasksWidget> createState() => _TasksWidgetState();
}

class _TasksWidgetState extends State<TasksWidget> {
  _TaskTab _selectedTab = _TaskTab.all;

  Future<void> _showAddTaskModal() async {
    var title = '';
    var subtitle = '';
    AppRouter.showNavbar.value = false;

    try {
      await showModalBottomSheet<void>(
        context: context,
        isScrollControlled: true,
        backgroundColor: const Color(0xFF0C357E),
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(18)),
        ),
        builder: (modalContext) {
          return Padding(
            padding: EdgeInsets.only(
              left: 16,
              right: 16,
              top: 16,
              bottom: MediaQuery.of(modalContext).viewInsets.bottom + 16,
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Add Task',
                  style: GoogleFonts.inter(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 12),
                TextField(
                  textInputAction: TextInputAction.next,
                  onChanged: (value)  => title = value,
                  style: GoogleFonts.inter(color: Colors.white),
                  decoration: InputDecoration(
                    labelText: 'Title',
                    labelStyle: GoogleFonts.inter(color: const Color(0xFFD4E2F5)),
                    filled: true,
                    fillColor: const Color(0xFF134FAF),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                TextField(
                  onChanged: (value) => subtitle = value,
                  style: GoogleFonts.inter(color: Colors.white),
                  decoration: InputDecoration(
                    labelText: 'Subtitle (optional)',
                    labelStyle: GoogleFonts.inter(color: const Color(0xFFD4E2F5)),
                    filled: true,
                    fillColor: const Color(0xFF134FAF),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),
                const SizedBox(height: 14),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF1E69D2),
                      foregroundColor: Colors.white,
                    ),
                    onPressed: () async {
                      final trimmedTitle = title.trim();
                      if (trimmedTitle.isEmpty) return;

                      await widget.onAddTask?.call(trimmedTitle, subtitle.trim());

                      if (!mounted) return;
                      Navigator.of(modalContext).pop();
                    },
                    child: Text(
                      'Add Task',
                      style: GoogleFonts.inter(fontWeight: FontWeight.w600),
                    ),
                  ),
                ),
              ],
            ),
          );
        } 
      );
    }finally{
      AppRouter.showNavbar.value = true;
    }
  }

  @override
  Widget build(BuildContext context) {
    final activeTasks = widget.tasks.where((task) => !task.isCompleted).toList();
    final completedTasks = widget.tasks.where((task) => task.isCompleted).toList();
    final visibleTasks = _selectedTab == _TaskTab.all ? activeTasks : completedTasks;
    final emptyText =
        _selectedTab == _TaskTab.all ? 'No tasks set for this date.' : 'No completed tasks yet.';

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
        _TaskTabs(
          selectedTab: _selectedTab,
          onTabSelected: (tab) => setState(() => _selectedTab = tab),
        ),
        const SizedBox(height: 6),
        const SizedBox(height: 10),
        SizedBox(
          height: 300,
          child: Stack(
            children: [
              Container(
                width: double.infinity,
                padding: const EdgeInsets.fromLTRB(16, 12, 14, 62),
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
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      if (widget.isLoading)
                        const Padding(
                          padding: EdgeInsets.symmetric(vertical: 24),
                          child: CircularProgressIndicator(strokeWidth: 2.2, color: Colors.white),
                        ),
                      if (!widget.isLoading && visibleTasks.isEmpty)
                        Padding(
                          padding: const EdgeInsets.symmetric(vertical: 24),
                          child: Text(
                            emptyText,
                            style: GoogleFonts.inter(
                              color: const Color(0xFFD4E2F5),
                              fontSize: 15,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                      for (final task in visibleTasks)
                        _TaskRow(
                          item: task,
                          onToggle: widget.onToggleTask,
                          isInCompletedSection: _selectedTab == _TaskTab.completed,
                        ),
                    ],
                  ),
                ),
              ),
              Positioned(
                right: 14,
                bottom: 12,
                child: _AddTaskButton(
                  onTap: _showAddTaskModal,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _TaskTabs extends StatelessWidget {
  const _TaskTabs({
    required this.selectedTab,
    required this.onTabSelected,
  });

  final _TaskTab selectedTab;
  final ValueChanged<_TaskTab> onTabSelected;

  @override
  Widget build(BuildContext context) {
    final allSelected = selectedTab == _TaskTab.all;
    final completedSelected = selectedTab == _TaskTab.completed;

    return Row(
      children: [
        InkWell(
          borderRadius: const BorderRadius.all(Radius.circular(10)),
          onTap: () => onTabSelected(_TaskTab.all),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 26, vertical: 8),
            decoration: BoxDecoration(
              color: allSelected ? const Color(0xFF1E69D2) : Colors.transparent,
              borderRadius: const BorderRadius.all(Radius.circular(10)),
            ),
            child: Text(
              'All',
              style: GoogleFonts.inter(
                color: Colors.white,
                fontSize: 16,
                fontWeight: allSelected ? FontWeight.w600 : FontWeight.w500,
              ),
            ),
          ),
        ),
        const SizedBox(width: 14),
        InkWell(
          borderRadius: const BorderRadius.all(Radius.circular(10)),
          onTap: () => onTabSelected(_TaskTab.completed),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            decoration: BoxDecoration(
              color: completedSelected ? const Color(0xFF1E69D2) : Colors.transparent,
              borderRadius: const BorderRadius.all(Radius.circular(10)),
            ),
            child: Text(
              'Completed',
              style: GoogleFonts.inter(
                color: const Color(0xFFCCDAEC),
                fontSize: 16,
                fontWeight: completedSelected ? FontWeight.w600 : FontWeight.w500,
              ),
            ),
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
  final bool isInCompletedSection;

  const _TaskRow({
    required this.item,
    this.onToggle,
    this.isInCompletedSection = false,
  });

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
                    color: isInCompletedSection ? const Color(0xFFD4E2F5) : Colors.white,
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                    decoration: isInCompletedSection ? TextDecoration.lineThrough : null,
                    decorationColor: const Color(0xFFD4E2F5),
                  ),
                ),
                Text(
                  item.subtitle,
                  style: GoogleFonts.inter(
                    color: const Color(0xFFD4E2F5),
                    fontSize: 14,
                    fontWeight: FontWeight.w400,
                    decoration: isInCompletedSection ? TextDecoration.lineThrough : null,
                    decorationColor: const Color(0xFFD4E2F5),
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
  const _AddTaskButton({required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(20),
      child: Container(
        width: 40,
        height: 40,
        decoration: BoxDecoration(
          color: const Color(0xFF0C50A4),
          shape: BoxShape.circle,
          border: Border.all(color: const Color(0xFF2B8BE8), width: 2),
        ),
        child: const Icon(Icons.add, color: Colors.white, size: 24),
      ),
    );
  }
}