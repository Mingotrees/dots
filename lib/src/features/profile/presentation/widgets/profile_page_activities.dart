import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:skeletonizer/skeletonizer.dart';
import '../../domain/entities/profile_activity.dart';
import '../../domain/entities/suggested_user.dart';

class ProfilePageActivities extends StatelessWidget {
  final bool isLoading;
  final List<ProfileActivity> activities;
  final List<SuggestedUser> suggestions;
  final ValueChanged<String>? onAddFriend;
  final Set<String> sendingRequestIds;
  final Set<String> sentRequestIds;
  const ProfilePageActivities({
    super.key,
    this.isLoading = false,
    required this.activities,
    this.suggestions = const [],
    this.onAddFriend,
    this.sendingRequestIds = const {},
    this.sentRequestIds = const {},
  });
  @override
  Widget build(BuildContext context) {
    const horizontalPadding = 30.0;
    const headerSize = 27.0;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: horizontalPadding),
          child: Text(
            'People You May Know',
            style: GoogleFonts.inter(
              color: Colors.white,
              fontSize: headerSize,
              fontWeight: FontWeight.w800,
            ),
          ),
        ),
        const Gap(10),
        Skeletonizer(
          enabled: isLoading,
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              spacing: 10,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const Gap(20),
                if (suggestions.isEmpty && !isLoading)
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    child: Text(
                      'No suggestions right now.',
                      style: GoogleFonts.inter(
                        color: Colors.white.withValues(alpha: 0.75),
                        fontSize: 13,
                      ),
                    ),
                  )
                else
                  ...suggestions.map((s) {
                    final isSending = sendingRequestIds.contains(s.uid);
                    final isSent = sentRequestIds.contains(s.uid);
                    final mutualLabel = s.mutualCount == 1
                        ? '1 mutual friend'
                        : '${s.mutualCount} mutual friends';
                    return _pymk(
                      uid: s.uid,
                      name: s.username,
                      mutualCount: mutualLabel,
                      avatarUrl: s.profilePic,
                      isSending: isSending,
                      isSent: isSent,
                      onAddFriend: onAddFriend,
                    );
                  }),
                const Gap(10),
              ],
            ),
          ),
        ),
        const Gap(20),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: horizontalPadding),
          child: Skeletonizer(
            enabled: isLoading,
            child: Column(
              spacing: 10,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Activities',
                  style: GoogleFonts.inter(
                    color: Colors.white,
                    fontSize: headerSize,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                if (activities.isEmpty)
                  Text(
                    'No recent activity yet.',
                    style: GoogleFonts.inter(
                      color: Colors.white.withValues(alpha: 0.75),
                      fontSize: 13,
                    ),
                  )
                else
                  ...activities.map(
                    (activity) => _activityTab(
                      activity.title.isEmpty ? 'Activity' : activity.title,
                      activity.description,
                      _formatTimeAgo(activity.createdAt),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

String _formatTimeAgo(DateTime? date) {
  if (date == null) return 'just now';
  final now = DateTime.now();
  final diff = now.difference(date);
  if (diff.inMinutes < 1) return 'just now';
  if (diff.inHours < 1) return '${diff.inMinutes}m ago';
  if (diff.inDays < 1) return '${diff.inHours}h ago';
  if (diff.inDays == 1) return '1 day ago';
  return '${diff.inDays} days ago';
}

Widget _activityTab(String username, String content, String date) {
  return Container(
    padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 20),
    height: 105,
    width: double.infinity,
    decoration: BoxDecoration(
      color: const Color.fromRGBO(0, 0, 0, 0.4),
      borderRadius: BorderRadius.circular(20),
      boxShadow: const [
        BoxShadow(
          color: Color.fromRGBO(0, 0, 0, 0.2),
          spreadRadius: 2,
          blurRadius: 5,
          offset: Offset(0, 3),
        ),
      ],
    ),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      spacing: 10,
      children: [
        Container(
          height: 50,
          width: 50,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(25),
            color: Colors.pink,
          ),
        ),
        Container(
          width: 175,
          padding: const EdgeInsets.only(top: 12),
          child: Column(
            spacing: 2,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                username,
                style: GoogleFonts.inter(
                  color: Colors.white,
                  fontSize: 17,
                  fontWeight: FontWeight.w700,
                ),
              ),
              SizedBox(
                height: 36,
                width: double.infinity,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      content,
                      style: GoogleFonts.inter(
                        color: Colors.white,
                        fontSize: 11,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        Container(
          width: 50,
          padding: const EdgeInsets.only(top: 17),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                date,
                style: GoogleFonts.inter(
                  color: Colors.white.withValues(alpha: 0.5),
                  fontSize: 10,
                ),
              ),
            ],
          ),
        ),
      ],
    ),
  );
}

Widget _pymk({
  required String uid,
  required String name,
  required String mutualCount,
  required String avatarUrl,
  required bool isSending,
  required bool isSent,
  ValueChanged<String>? onAddFriend,
}) {
  return Container(
    height: 210,
    width: 175,
    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
    decoration: BoxDecoration(
      color: Colors.black.withValues(alpha: 0.3),
      borderRadius: BorderRadius.circular(20),
      boxShadow: const [
        BoxShadow(
          color: Color.fromRGBO(0, 0, 0, 0.2),
          spreadRadius: 2,
          blurRadius: 5,
          offset: Offset(0, 3),
        ),
      ],
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      spacing: 10,
      children: [
        _avatar(avatarUrl),
        Column(
          spacing: 2,
          children: [
            Text(
              name,
              style: GoogleFonts.inter(
                color: Colors.white,
                fontSize: 17,
                fontWeight: FontWeight.w700,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                Expanded(
                  child: Text(
                    mutualCount,
                    style: GoogleFonts.inter(color: Colors.white, fontSize: 11),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
          ],
        ),
        InkWell(
          onTap: (isSending || isSent || onAddFriend == null)
              ? null
              : () => onAddFriend(uid),
          borderRadius: BorderRadius.circular(10),
          child: Container(
            height: 35,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Center(
              child: isSending
                  ? const SizedBox(
                      width: 16,
                      height: 16,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : Text(
                      isSent ? 'Sent' : 'Add Friend',
                      style: GoogleFonts.inter(
                        color: Colors.black,
                        fontSize: 15,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
            ),
          ),
        ),
      ],
    ),
  );
}

Widget _avatar(String avatarUrl) {
  if (avatarUrl.isNotEmpty) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(33),
      child: Image.network(
        avatarUrl,
        height: 65,
        width: 65,
        fit: BoxFit.cover,
        errorBuilder: (_, _, _) => _avatarFallback(),
      ),
    );
  }
  return _avatarFallback();
}

Widget _avatarFallback() {
  return Container(
    height: 65,
    width: 65,
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(33),
    ),
    child: const Icon(Icons.person, color: Colors.black54),
  );
}
