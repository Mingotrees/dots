import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'task_create_tab_dialog.dart';
import 'task_tab_item.dart';
import 'task_tabs_modal.dart';

class TaskTabs extends StatelessWidget {
  const TaskTabs({
    super.key,
    required this.tabs,
    required this.selectedTabId,
    required this.onTabSelected,
    this.onCreateTab,
  });

  final List<TaskTabItem> tabs;
  final String selectedTabId;
  final ValueChanged<String> onTabSelected;
  final ValueChanged<String>? onCreateTab;

  static const _tabHorizontalPadding = 18.0;
  static const _tabVerticalPadding = 8.0;
  static const _tabSpacing = 0.0;
  static const _listSpacing = 16.0;

  double _measureTextWidth(String text, TextStyle style) {
    final painter = TextPainter(
      text: TextSpan(text: text, style: style),
      maxLines: 1,
      textDirection: TextDirection.ltr,
    )..layout();
    return painter.width;
  }

  double _tabWidth(String label, TextStyle style) {
    return _measureTextWidth(label, style) + (_tabHorizontalPadding * 2);
  }

  Future<void> _showCreateTabDialog(BuildContext context) async {
    if (onCreateTab == null) {
      return;
    }

    final result = await TaskCreateTabDialog.show(context);
    if (result != null && result.trim().isNotEmpty) {
      onCreateTab?.call(result.trim());
    }
  }

  Widget _buildTabButton(
    BuildContext context, {
    required TaskTabItem tab,
    required bool isSelected,
  }) {
    final textColor = isSelected ? Colors.white : const Color(0xFFCCDAEC);

    return InkWell(
      borderRadius: const BorderRadius.all(Radius.circular(10)),
      onTap: () => onTabSelected(tab.id),
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: _tabHorizontalPadding,
          vertical: _tabVerticalPadding,
        ),
        decoration: BoxDecoration(
          color: isSelected ? const Color(0xFF1E69D2) : Colors.transparent,
          borderRadius: const BorderRadius.all(Radius.circular(10)),
        ),
        child: Text(
          tab.label,
          style: GoogleFonts.inter(
            color: textColor,
            fontSize: 16,
            fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
          ),
        ),
      ),
    );
  }

  Widget _buildMoreButton(BuildContext context) {
    return InkWell(
      borderRadius: const BorderRadius.all(Radius.circular(10)),
      onTap: () => TaskTabsModal.show(
        context: context,
        tabs: tabs,
        selectedTabId: selectedTabId,
        onTabSelected: onTabSelected,
      ),
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: _tabHorizontalPadding,
          vertical: _tabVerticalPadding,
        ),
        decoration: const BoxDecoration(
          color: Colors.transparent,
          borderRadius: BorderRadius.all(Radius.circular(10)),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.more_horiz, size: 18, color: Colors.white),
            const SizedBox(width: 4),
            Text(
              'More',
              style: GoogleFonts.inter(
                color: Colors.white,
                fontSize: 16,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildNewListButton(BuildContext context) {
    return InkWell(
      borderRadius: const BorderRadius.all(Radius.circular(10)),
      onTap: () => _showCreateTabDialog(context),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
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
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final baseTextStyle = GoogleFonts.inter(
      fontSize: 16,
      fontWeight: FontWeight.w500,
    );
    final newListTextStyle = GoogleFonts.inter(
      fontSize: 15,
      fontWeight: FontWeight.w500,
    );

    final selectedIndex = tabs.indexWhere((tab) => tab.id == selectedTabId);
    final displayTabs = List<TaskTabItem>.from(tabs);
    if (selectedIndex > 0) {
      final selectedTab = displayTabs.removeAt(selectedIndex);
      displayTabs.insert(0, selectedTab);
    }

    return LayoutBuilder(
      builder: (context, constraints) {
        final newListWidth =
            18 + 4 + _measureTextWidth('New List', newListTextStyle);
        final availableWidth =
            (constraints.maxWidth - newListWidth - _listSpacing).clamp(
              0.0,
              constraints.maxWidth,
            );

        final tabWidths = displayTabs
            .map((tab) => _tabWidth(tab.label, baseTextStyle))
            .toList();
        final moreWidth = _tabWidth('More', baseTextStyle) + 18 + 4;

        double usedWidth = 0;
        int visibleCount = 0;
        bool needsMore = false;

        for (int i = 0; i < tabWidths.length; i++) {
          final nextWidth = tabWidths[i] + (visibleCount > 0 ? _tabSpacing : 0);
          if (usedWidth + nextWidth <= availableWidth) {
            usedWidth += nextWidth;
            visibleCount++;
          } else {
            needsMore = true;
            break;
          }
        }

        if (needsMore) {
          double usedWithMore =
              usedWidth + (visibleCount > 0 ? _tabSpacing : 0) + moreWidth;

          while (visibleCount > 0 && usedWithMore > availableWidth) {
            visibleCount--;
            usedWidth -= tabWidths[visibleCount];
            if (visibleCount > 0) {
              usedWidth -= _tabSpacing;
            }
            usedWithMore =
                usedWidth + (visibleCount > 0 ? _tabSpacing : 0) + moreWidth;
          }
        }

        // On very narrow widths, keep one tab visible and allow horizontal
        // scroll so the overflow action stays reachable.
        if (displayTabs.isNotEmpty && visibleCount == 0) {
          visibleCount = 1;
          needsMore = true;
        }

        final visibleTabs = displayTabs.take(visibleCount).toList();

        return Row(
          children: [
            Expanded(
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    for (int i = 0; i < visibleTabs.length; i++) ...[
                      _buildTabButton(
                        context,
                        tab: visibleTabs[i],
                        isSelected: visibleTabs[i].id == selectedTabId,
                      ),
                      if (i != visibleTabs.length - 1)
                        const SizedBox(width: _tabSpacing),
                    ],
                    if (needsMore) ...[
                      if (visibleTabs.isNotEmpty)
                        const SizedBox(width: _tabSpacing),
                      _buildMoreButton(context),
                    ],
                  ],
                ),
              ),
            ),
            const SizedBox(width: _listSpacing),
            _buildNewListButton(context),
          ],
        );
      },
    );
  }
}
