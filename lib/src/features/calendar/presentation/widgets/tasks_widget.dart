import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:dots/src/routing/app_router.dart';
import '../../calendar.dart';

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
  TaskTab _selectedTab = TaskTab.all;

  Future<void> _showAddTaskModal() async {
    AppRouter.showNavbar.value = false;
    try {
      await showModalBottomSheet<void>(
        context: context,
        isScrollControlled: true,
        backgroundColor: const Color(0xFF0C357E),
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(18)),
        ),
        builder: (_) {
          return AddTaskModalWidget(
            onSubmit: (title, subtitle) async {
              await widget.onAddTask?.call(title, subtitle);
            },
          );
        },
      );
    } finally {
      AppRouter.showNavbar.value = true;
    }
  }

  @override
  Widget build(BuildContext context) {
    final activeTasks = widget.tasks.where((task) => !task.isCompleted).toList();
    final completedTasks = widget.tasks.where((task) => task.isCompleted).toList();
    final visibleTasks = _selectedTab == TaskTab.all ? activeTasks : completedTasks;
    final emptyText =
      _selectedTab == TaskTab.all ? 'No tasks set for this date.' : 'No completed tasks yet.';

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
        TaskTabs(
          selectedTab: _selectedTab,
          onTabSelected: (tab) => setState(() => _selectedTab = tab),
        ),
        const SizedBox(height: 6),
        const SizedBox(height: 10),
        SizedBox(
          height: 300,
          child: Stack(
            children: [
              TaskListPanel(
                tasks: visibleTasks,
                isLoading: widget.isLoading,
                emptyText: emptyText,
                isInCompletedSection: _selectedTab == TaskTab.completed,
                onToggle: widget.onToggleTask,
              ),
              Positioned(
                right: 14,
                bottom: 12,
                child: AddTaskButton(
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
