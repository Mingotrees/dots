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
      child: LayoutBuilder(
        builder: (context, constraints) {
          final isNarrow = constraints.maxWidth < 390;
          final availableButtonWidth =
              isNarrow ? constraints.maxWidth : constraints.maxWidth - 120;
          final buttonWidth = ((availableButtonWidth - 12) / 2).clamp(96.0, 140.0);

          final avatar = Container(
            width: isNarrow ? 72 : 80,
            height: isNarrow ? 72 : 80,
            decoration: BoxDecoration(
              color: Colors.white,
              shape: BoxShape.circle,
              image: hasAvatar
                  ? DecorationImage(
                      image: NetworkImage(avatarUrl!),
                      fit: BoxFit.cover,
                      scale: 1.0,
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
          );

          final details = Column(
            crossAxisAlignment:
                isNarrow ? CrossAxisAlignment.center : CrossAxisAlignment.start,
            children: [
              Text(
                name,
                textAlign: isNarrow ? TextAlign.center : TextAlign.start,
                style: GoogleFonts.inter(
                  color: Colors.white,
                  fontSize: isNarrow ? 24 : 28,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const Gap(4),
              Text(
                friendsText,
                textAlign: isNarrow ? TextAlign.center : TextAlign.start,
                style: GoogleFonts.inter(
                  color: Colors.white.withAlpha(90),
                  fontSize: 16,
                  fontWeight: FontWeight.w400,
                ),
              ),
              const Gap(12),
              Wrap(
                spacing: 12,
                runSpacing: 10,
                alignment: isNarrow ? WrapAlignment.center : WrapAlignment.start,
                children: [
                  ActionButton(
                    weight: FontWeight.w400,
                    label: 'edit profile',
                    backgroundColor: Colors.black.withOpacity(0.35),
                    textColor: Colors.white,
                    onTap: onEditProfileTap,
                    width: buttonWidth,
                    fontSize: 15,
                    height: 40,
                    borderRadius: 999,
                  ),
                  ActionButton(
                    weight: FontWeight.w400,
                    label: 'settings',
                    backgroundColor: Colors.white,
                    textColor: Colors.black,
                    onTap: onSettingsTap,
                    width: buttonWidth,
                    fontSize: 15,
                    height: 40,
                    borderRadius: 999,
                  ),
                ],
              ),
            ],
          );

          if (isNarrow) {
            return Column(
              children: [avatar, const Gap(12), details],
            );
          }

          return Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [avatar, const Gap(28), Expanded(child: details)],
          );
        },
      ),
    );
  }
}
