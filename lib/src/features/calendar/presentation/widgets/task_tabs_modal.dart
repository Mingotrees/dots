import 'package:dots/src/routing/app_router.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'task_tab_item.dart';

class TaskTabsModal extends StatelessWidget {
  const TaskTabsModal({
    super.key,
    required this.tabs,
    required this.selectedTabId,
    required this.onTabSelected,
  });

  final List<TaskTabItem> tabs;
  final String selectedTabId;
  final ValueChanged<String> onTabSelected;

  static Future<void> show({
    required BuildContext context,
    required List<TaskTabItem> tabs,
    required String selectedTabId,
    required ValueChanged<String> onTabSelected,
  }) async {
    AppRouter.showNavbar.value = false;
    try {
      await showModalBottomSheet<void>(
        context: context,
        backgroundColor: const Color(0xFF0C357E),
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(18)),
        ),
        builder: (_) {
          return TaskTabsModal(
            tabs: tabs,
            selectedTabId: selectedTabId,
            onTabSelected: onTabSelected,
          );
        },
      );
    } finally {
      AppRouter.showNavbar.value = true;
    }
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: ListView.separated(
        shrinkWrap: true,
        itemCount: tabs.length,
        separatorBuilder: (_, __) =>
            const Divider(height: 1, color: Color(0xFF1E3E73)),
        itemBuilder: (context, index) {
          final tab = tabs[index];
          final isSelected = tab.id == selectedTabId;
          return ListTile(
            onTap: () {
              Navigator.of(context).pop();
              onTabSelected(tab.id);
            },
            title: Text(
              tab.label,
              style: GoogleFonts.inter(
                color: Colors.white,
                fontSize: 16,
                fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
              ),
            ),
            trailing: isSelected
                ? const Icon(Icons.check, color: Colors.white)
                : null,
          );
        },
      ),
    );
  }
}
