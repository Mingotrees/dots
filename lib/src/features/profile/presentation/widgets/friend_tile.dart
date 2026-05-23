import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'avatar_circle.dart';
import 'profile_page_friends.dart';

class FriendTile extends StatelessWidget {
  final FriendUiModel friend;
  final bool hasBottom;
  final VoidCallback? onRemoveFriend;

  const FriendTile({
    super.key,
    required this.friend,
    required this.hasBottom,
    this.onRemoveFriend,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 115,
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(
            color: Colors.white.withOpacity(0.6),
            width: hasBottom ? 1 : 0,
          ),
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          AvatarCircle(avatarUrl: friend.avatarUrl, size: 65),
          SizedBox(
            width: 190,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  friend.name,
                  overflow: TextOverflow.ellipsis,
                  style: GoogleFonts.inter(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Text(
                  friend.subtitle,
                  style: GoogleFonts.inter(
                    color: Colors.white.withOpacity(0.78),
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
          SizedBox(
            width: 40,
            child: IconButton(
              onPressed: onRemoveFriend,
              icon: const Icon(Icons.more_horiz, color: Colors.white, size: 22),
            ),
          ),
        ],
      ),
    );
  }
}
