import 'package:cloud_firestore/cloud_firestore.dart';

import '../../domain/entities/profile_activity.dart';

class ProfileActivityModel extends ProfileActivity {
  const ProfileActivityModel({
    required super.id,
    required super.title,
    required super.description,
    required super.type,
    super.createdAt,
  });

  factory ProfileActivityModel.fromFirestore(
    DocumentSnapshot<Map<String, dynamic>> doc,
  ) {
    final data = doc.data() ?? {};

    return ProfileActivityModel(
      id: doc.id,
      title: data['title'] ?? '',
      description: data['description'] ?? '',
      type: data['type'] ?? '',
      createdAt: data['createdAt'] is Timestamp
          ? (data['createdAt'] as Timestamp).toDate()
          : null,
    );
  }
}
