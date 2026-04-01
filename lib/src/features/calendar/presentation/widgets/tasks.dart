import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:dots/src/routing/app_router.dart';
import '../../calendar.dart';
import 'task_tab_item.dart';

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
  final Future<void> Function(String title, String subtitle, String tabId)?
  onAddTask;

  @override
  State<TasksWidget> createState() => _TasksWidgetState();
}

class _TasksWidgetState extends State<TasksWidget> {
  final List<TaskTabItem> _tabs = [
    const TaskTabItem(id: 'all', label: 'All'),
    const TaskTabItem(id: 'completed', label: 'Completed'),
  ];
  String _selectedTabId = 'all';

  String _tabIdFromName(String name) {
    final base = name
        .toLowerCase()
        .replaceAll(RegExp(r'[^a-z0-9]+'), '-')
        .replaceAll(RegExp(r'^-|-$'), '');
    final root = base.isEmpty ? 'list' : base;
    var candidate = root;
    var suffix = 1;

    while (_tabs.any((tab) => tab.id == candidate)) {
      suffix += 1;
      candidate = '$root-$suffix';
    }

    return candidate;
  }

  void _createTab(String name) {
    final trimmed = name.trim();
    if (trimmed.isEmpty) {
      return;
    }

    final id = _tabIdFromName(trimmed);
    setState(() {
      _tabs.add(TaskTabItem(id: id, label: trimmed));
      _selectedTabId = id;
    });
  }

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
              final tabId = _selectedTabId == 'completed'
                  ? 'all'
                  : _selectedTabId;
              await widget.onAddTask?.call(title, subtitle, tabId);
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
    final activeTasks = widget.tasks
        .where((task) => !task.isCompleted)
        .toList();
    final completedTasks = widget.tasks
        .where((task) => task.isCompleted)
        .toList();
    final isCompletedTab = _selectedTabId == 'completed';
    final isAllTab = _selectedTabId == 'all';
    final visibleTasks = isCompletedTab
        ? completedTasks
        : isAllTab
        ? widget.tasks
        : widget.tasks.where((task) => task.tabId == _selectedTabId).toList();
    final emptyText = isCompletedTab
        ? 'No completed tasks yet.'
        : isAllTab
        ? 'No tasks set for this date.'
        : 'No tasks in this list.';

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
          tabs: _tabs,
          selectedTabId: _selectedTabId,
          onTabSelected: (tabId) => setState(() => _selectedTabId = tabId),
          onCreateTab: _createTab,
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
                isInCompletedSection: isCompletedTab,
                onToggle: widget.onToggleTask,
              ),
              Positioned(
                right: 15,
                bottom: 45,
                child: AddTaskButton(onTap: _showAddTaskModal),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
