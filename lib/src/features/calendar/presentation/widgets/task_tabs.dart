import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

enum TaskTab { all, completed }

class TaskTabs extends StatelessWidget {
  const TaskTabs({
    super.key,
    required this.selectedTab,
    required this.onTabSelected,
  });

  final TaskTab selectedTab;
  final ValueChanged<TaskTab> onTabSelected;

  @override
  Widget build(BuildContext context) {
    final allSelected = selectedTab == TaskTab.all;
    final completedSelected = selectedTab == TaskTab.completed;

    return Row(
      children: [
        InkWell(
          borderRadius: const BorderRadius.all(Radius.circular(10)),
          onTap: () => onTabSelected(TaskTab.all),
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
          onTap: () => onTabSelected(TaskTab.completed),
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
        // const Icon(Icons.add, size: 18, color: Colors.white),
        // const SizedBox(width: 4),
        // Text(
        //   'New List',
        //   style: GoogleFonts.inter(
        //     color: const Color(0xFFDDE7F5),
        //     fontSize: 15,
        //     fontWeight: FontWeight.w500,
        //   ),
        // ),
      ],
    );
  }
}
