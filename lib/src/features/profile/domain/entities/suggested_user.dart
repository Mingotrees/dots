class SuggestedUser {
  final String uid;
  final String username;
  final String profilePic;
  final int mutualCount;
  const SuggestedUser({
    required this.uid,
    required this.username,
    required this.profilePic,
    this.mutualCount = 0,
  });
}
