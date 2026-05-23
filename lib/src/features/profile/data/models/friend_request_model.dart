import 'package:cloud_firestore/cloud_firestore.dart';

import '../../domain/entities/friend_request.dart';

class FriendRequestModel extends FriendRequest {
  const FriendRequestModel({
    required super.uid,
    required super.username,
    super.profilePic,
    super.mutualCount,
    super.createdAt,
  });

  factory FriendRequestModel.fromUserDocument(
    DocumentSnapshot<Map<String, dynamic>> userDoc, {
    required Map<String, dynamic> requestData,
    int mutualCount = 0,
  }) {
    final userData = userDoc.data() ?? {};

    return FriendRequestModel(
      uid: userDoc.id,
      username: userData['username'] ?? 'Unknown User',
      profilePic: userData['profilePic'],
      mutualCount: mutualCount,
      createdAt: requestData['createdAt'] is Timestamp
          ? (requestData['createdAt'] as Timestamp).toDate()
          : null,
    );
  }
}
