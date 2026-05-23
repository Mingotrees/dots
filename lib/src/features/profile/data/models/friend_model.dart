import 'package:cloud_firestore/cloud_firestore.dart';

import '../../domain/entities/friend.dart';

class FriendModel extends Friend {
  const FriendModel({
    required super.uid,
    required super.username,
    required super.profilePic,
    required super.mutualCount,
  });

  factory FriendModel.fromUserDocument(
    DocumentSnapshot<Map<String, dynamic>> doc, {
    int mutualCount = 0,
  }) {
    final data = doc.data() ?? <String, dynamic>{};

    return FriendModel(
      uid: doc.id,
      username: data['username'] ?? 'Unknown User',
      profilePic: data['profilePic'] ?? '',
      mutualCount: mutualCount,
    );
  }
}
