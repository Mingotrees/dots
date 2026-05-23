import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:google_fonts/google_fonts.dart';

import 'action_button.dart';
import 'avatar_circle.dart';
import 'profile_page_friends.dart';

class FriendRequestCard extends StatelessWidget {
  final FriendRequestUiModel request;
  final VoidCallback? onAccept;
  final VoidCallback? onReject;

  const FriendRequestCard({
    super.key,
    required this.request,
    this.onAccept,
    this.onReject,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 120,
      width: double.infinity,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          AvatarCircle(avatarUrl: request.avatarUrl, size: 70),
          SizedBox(
            width: 265,
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 6),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Text(
                          request.name,
                          overflow: TextOverflow.ellipsis,
                          style: GoogleFonts.inter(
                            color: Colors.white,
                            fontSize: 20,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                      Text(
                        request.timeAgo,
                        style: GoogleFonts.inter(
                          color: Colors.white.withOpacity(0.7),
                          fontSize: 10,
                        ),
                      ),
                    ],
                  ),
                  const Gap(4),
                  Text(
                    request.subtitle,
                    style: GoogleFonts.inter(
                      color: Colors.white.withOpacity(0.7),
                      fontSize: 11,
                    ),
                  ),
                  const Gap(10),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      ActionButton(
                        label: 'Accept',
                        backgroundColor: Colors.white,
                        textColor: const Color.fromRGBO(0, 15, 34, 1),
                        onTap: onAccept,
                        width: 110,
                        height: 47,
                      ),
                      ActionButton(
                        label: 'Reject',
                        backgroundColor: Colors.black.withOpacity(0.47),
                        textColor: Colors.white.withOpacity(0.9),
                        onTap: onReject,
                        width: 110,
                        height: 47,
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
