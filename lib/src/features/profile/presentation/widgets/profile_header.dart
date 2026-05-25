import 'package:dots/src/features/profile/presentation/widgets/action_button.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:gap/gap.dart';

class ProfileHeader extends StatelessWidget {
  final String name;
  final String friendsText;
  final String? avatarUrl;
  final VoidCallback? onEditProfileTap;
  final VoidCallback? onSettingsTap;
  const ProfileHeader({
    super.key,
    required this.name,
    required this.friendsText,
    this.avatarUrl,
    this.onEditProfileTap,
    this.onSettingsTap,
  });
  @override
  Widget build(BuildContext context) {
    final hasAvatar = avatarUrl != null && avatarUrl!.trim().isNotEmpty;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 30),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Container(
            width: 80,
            height: 80,
            decoration: BoxDecoration(
              color: Colors.white,
              shape: BoxShape.circle,
              image: hasAvatar
                  ? DecorationImage(
                      image: NetworkImage(avatarUrl!),
                      fit: BoxFit.cover,
                      scale: 1.0
                    )
                  : null,
            ),
            child: hasAvatar
                ? null
                : const Icon(
                    Icons.person,
                    size: 48,
                    color: Color.fromRGBO(0, 15, 34, 1),
                  ),
          ),
          const Gap(28),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: GoogleFonts.inter(
                    color: Colors.white,
                    fontSize: 28,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const Gap(4),
                Text(
                  friendsText,
                  style: GoogleFonts.inter(
                    color: Colors.white.withAlpha(90),
                    fontSize: 16,
                    fontWeight: FontWeight.w400,
                  ),
                ),
                const Gap(12),
                Row(
                  children: [
                    ActionButton(
                      weight: FontWeight(400),
                      label: 'edit profile',
                      backgroundColor: Colors.black.withOpacity(0.35),
                      textColor: Colors.white,
                      onTap: onEditProfileTap,
                      width: 120,
                      fontSize: 16,
                      height: 40,
                      borderRadius: 999,
                    ),
                    const Gap(12),
                    ActionButton(
                      weight: FontWeight(400),
                      label: 'settings',
                      backgroundColor: Colors.white,
                      textColor: Colors.black,
                      onTap: onSettingsTap,
                      width: 120,
                      fontSize: 16,
                      height: 40,
                      borderRadius: 999,
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
