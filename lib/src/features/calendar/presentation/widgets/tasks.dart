import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:dots/src/routing/app_router.dart';
import '../../calendar.dart';
import 'task_tab_item.dart';
import 'package:gap/gap.dart';

class TasksWidget extends StatelessWidget {
  const TasksWidget({
    super.key,
    required this.selectedDate,
    required this.tasks,
    required this.tabs,
    required this.selectedTabId,
    this.isLoading = false,
    this.onToggleTask,
    this.onAddTask,
    this.onTabSelected,
    this.onCreateTab,
  });

  final DateTime selectedDate;
  final List<CalendarTask> tasks;
  final List<TaskTab> tabs;
  final String selectedTabId;
  final bool isLoading;
  final void Function(CalendarTask task, bool isCompleted)? onToggleTask;
  final Future<void> Function(String title, String subtitle, String tabId)?
  onAddTask;
  final ValueChanged<String>? onTabSelected;
  final ValueChanged<String>? onCreateTab;

  Future<void> _showAddTaskModal(BuildContext context) async {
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
              final tabId = selectedTabId == 'completed'
                  ? 'all'
                  : selectedTabId;
              await onAddTask?.call(title, subtitle, tabId);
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
    final taskTabItems = tabs
        .map((tab) => TaskTabItem(id: tab.id, label: tab.label))
        .toList();
    final activeTasks = tasks.where((task) => !task.isCompleted).toList();
    final completedTasks = tasks.where((task) => task.isCompleted).toList();
    final isCompletedTab = selectedTabId == 'completed';
    final isAllTab = selectedTabId == 'all';
    final visibleTasks = isCompletedTab
        ? completedTasks
        : isAllTab
        ? activeTasks
        : activeTasks.where((task) => task.tabId == selectedTabId).toList();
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
        Gap(12),
        TaskTabs(
          tabs: taskTabItems,
          selectedTabId: selectedTabId,
          onTabSelected: (tabId) => onTabSelected?.call(tabId),
          onCreateTab: (label) => onCreateTab?.call(label),
        ),
        Gap(6),
        Gap(10),
        SizedBox(
          height: 300,
          child: Stack(
            children: [
              TaskListPanel(
                tasks: visibleTasks,
                isLoading: isLoading,
                emptyText: emptyText,
                isInCompletedSection: isCompletedTab,
                onToggle: onToggleTask,
              ),
              Positioned(
                right: 15,
                bottom: 45,
                child: AddTaskButton(onTap: () => _showAddTaskModal(context)),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
