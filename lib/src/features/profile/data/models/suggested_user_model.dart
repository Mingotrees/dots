import '../../domain/entities/suggested_user.dart';

class SuggestedUserModel extends SuggestedUser {
  const SuggestedUserModel({
    required super.uid,
    required super.username,
    required super.profilePic,
    super.mutualCount,
  });
  factory SuggestedUserModel.fromMap(String uid, Map<String, dynamic> data) {
    return SuggestedUserModel(
      uid: uid,
      username: (data['username'] ?? '').toString(),
      profilePic: (data['profilePic'] ?? '').toString(),
      mutualCount: (data['mutualCount'] is num)
          ? (data['mutualCount'] as num).toInt()
          : 0,
    );
  }
}
