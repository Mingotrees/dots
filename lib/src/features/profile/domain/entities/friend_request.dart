class FriendRequest {
  final String uid;
  final String username;
  final String? profilePic;
  final int mutualCount;
  final DateTime? createdAt;

  const FriendRequest({
    required this.uid,
    required this.username,
    this.profilePic,
    this.mutualCount = 0,
    this.createdAt,
  });

  String get timeAgoText {
    if (createdAt == null) return '';

    final diff = DateTime.now().difference(createdAt!);

    if (diff.inDays >= 1) return '${diff.inDays} days';
    if (diff.inHours >= 1) return '${diff.inHours} hours';
    if (diff.inMinutes >= 1) return '${diff.inMinutes} minutes';

    return 'Just now';
  }
}
