import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:skeletonizer/skeletonizer.dart';

import 'friend_request_card.dart';
import 'friend_tile.dart';

class FriendRequestUiModel {
  final String uid;
  final String name;
  final String subtitle;
  final String timeAgo;
  final String? avatarUrl;

  const FriendRequestUiModel({
    required this.uid,
    required this.name,
    required this.subtitle,
    required this.timeAgo,
    this.avatarUrl,
  });
}

class FriendUiModel {
  final String uid;
  final String name;
  final String subtitle;
  final String? avatarUrl;

  const FriendUiModel({
    required this.uid,
    required this.name,
    required this.subtitle,
    this.avatarUrl,
  });
}

class ProfilePageFriends extends StatelessWidget {
  final bool isLoading;
  final List<FriendRequestUiModel> requests;
  final List<FriendUiModel> friends;
  final VoidCallback? onViewAllRequests;
  final ValueChanged<String>? onAcceptRequest;
  final ValueChanged<String>? onRejectRequest;
  final ValueChanged<String>? onRemoveFriend;

  const ProfilePageFriends({
    super.key,
    this.isLoading = false,
    this.requests = const [],
    this.friends = const [],
    this.onViewAllRequests,
    this.onAcceptRequest,
    this.onRejectRequest,
    this.onRemoveFriend,
  });

  @override
  Widget build(BuildContext context) {
    const horizontalPadding = 30.0;
    const headerSize = 25.0;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: horizontalPadding),
          child: Skeletonizer(
            enabled: isLoading,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Gap(10),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Requests',
                      style: GoogleFonts.inter(
                        color: Colors.white,
                        fontSize: headerSize,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    GestureDetector(
                      onTap: onViewAllRequests,
                      child: Text(
                        'View All',
                        style: GoogleFonts.inter(
                          color: Colors.white,
                          fontSize: 13,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                    ),
                  ],
                ),
                const Gap(10),
                if (requests.isEmpty && !isLoading)
                  _emptySectionText('No friend requests yet.')
                else
                  ...requests.map(
                    (request) => Padding(
                      padding: const EdgeInsets.only(bottom: 8),
                      child: FriendRequestCard(
                        request: request,
                        onAccept: onAcceptRequest == null
                            ? null
                            : () => onAcceptRequest!(request.uid),
                        onReject: onRejectRequest == null
                            ? null
                            : () => onRejectRequest!(request.uid),
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ),
        const Gap(10),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: horizontalPadding),
          child: Skeletonizer(
            enabled: isLoading,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Friends',
                  style: GoogleFonts.inter(
                    color: Colors.white,
                    fontSize: headerSize,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const Gap(10),
                if (friends.isEmpty && !isLoading)
                  _emptySectionText('No friends yet.')
                else
                  ...friends.asMap().entries.map((entry) {
                    final index = entry.key;
                    final friend = entry.value;

                    return FriendTile(
                      friend: friend,
                      hasBottom: index != friends.length - 1,
                      onRemoveFriend: onRemoveFriend == null
                          ? null
                          : () => onRemoveFriend!(friend.uid),
                    );
                  }),
                const Gap(20),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

Widget _emptySectionText(String text) {
  return Padding(
    padding: const EdgeInsets.symmetric(vertical: 16),
    child: Text(
      text,
      style: GoogleFonts.inter(
        color: Colors.white.withOpacity(0.7),
        fontSize: 13,
      ),
    ),
  );
}
