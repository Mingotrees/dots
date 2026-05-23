import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:gap/gap.dart';

import '../bloc/profile_tab_state.dart';

class ProfileTabBar extends StatelessWidget {
  final ProfileTab selectedTab;
  final ValueChanged<ProfileTab> onTabSelected;

  const ProfileTabBar({
    super.key,
    required this.selectedTab,
    required this.onTabSelected,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 30),
      child: Column(
        children: [
          Row(
            children: [
              _tabItem(label: 'Activities', tab: ProfileTab.activities),
              const Gap(28),
              _tabItem(label: 'Statistics', tab: ProfileTab.statistics),
              const Gap(28),
              _tabItem(label: 'Friends', tab: ProfileTab.friends),
            ],
          ),
          const Gap(14),
          Container(height: 1, color: Colors.white.withOpacity(0.45)),
        ],
      ),
    );
  }

  Widget _tabItem({required String label, required ProfileTab tab}) {
    final isSelected = selectedTab == tab;

    return GestureDetector(
      onTap: () => onTabSelected(tab),
      child: Column(
        children: [
          Text(
            label,
            style: GoogleFonts.inter(
              color: isSelected ? Colors.white : Colors.white.withOpacity(0.65),
              fontSize: 16,
              fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
            ),
          ),
          const Gap(10),
          Container(
            height: 2,
            width: label == 'Statistics' ? 72 : 58,
            color: isSelected ? Colors.white : Colors.transparent,
          ),
        ],
      ),
    );
  }
}
