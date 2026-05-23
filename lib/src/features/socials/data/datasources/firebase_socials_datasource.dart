import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart' as fb;
import 'package:flutter/foundation.dart';

import 'package:dots/src/features/socials/data/datasources/socials_datasource.dart';
import 'package:dots/src/features/socials/data/models/leaderboard_entry_model.dart';

class FirebaseSocialsDatasource implements SocialsDataSource {
  final FirebaseFirestore _firestore;
  final fb.FirebaseAuth _auth;

  FirebaseSocialsDatasource({
    FirebaseFirestore? firestore,
    fb.FirebaseAuth? auth,
  }) : _firestore = firestore ?? FirebaseFirestore.instance,
       _auth = auth ?? fb.FirebaseAuth.instance;

  CollectionReference<Map<String, dynamic>> get _publicUsers =>
      _firestore.collection('publicUsers');

  CollectionReference<Map<String, dynamic>> _friendsRef(String uid) =>
      _firestore.collection('users').doc(uid).collection('friends');

  CollectionReference<Map<String, dynamic>> get _users =>
      _firestore.collection('users');
  CollectionReference<Map<String, dynamic>> _friendRequestsRef(String uid) =>
      _users.doc(uid).collection('friendRequests');

  @override
  Future<List<LeaderboardEntryModel>> getLeaderboard({int limit = 100}) async {
    try {
      final user = _auth.currentUser;
      debugPrint('getLeaderboard auth uid: ${user?.uid}');

      if (user == null) {
        throw Exception('User not signed in');
      }

      final uid = user.uid;

      debugPrint('reading friends from users/$uid/friends');
      final friendsSnap = await _friendsRef(uid).get();

      if (friendsSnap.docs.isEmpty) {
        debugPrint('No friends found for user $uid');
        return [];
      }

      final friendIds = friendsSnap.docs.map((doc) => doc.id).toList();

      // Include current user in the friends leaderboard if you want.
      final allIds = <String>{uid, ...friendIds}.toList();

      final results = <LeaderboardEntryModel>[];

      // Firestore whereIn supports a limited number of values per query,
      // so chunk the IDs to be safe.
      const chunkSize = 10;

      for (var i = 0; i < allIds.length; i += chunkSize) {
        final chunk = allIds.skip(i).take(chunkSize).toList();

        debugPrint('reading publicUsers chunk: $chunk');

        final snap = await _publicUsers
            .where(FieldPath.documentId, whereIn: chunk)
            .get();

        for (final doc in snap.docs) {
          final data = doc.data();

          results.add(
            LeaderboardEntryModel.fromMap({
              'id': doc.id,
              'name': data['username'] ?? data['name'] ?? '',
              'rank': 0, // set after sorting
              'streakDays': (data['currentStreak'] ?? 0) as int,
              'totalHours': (data['totalProductiveHours'] ?? 0) as int,
              'avatarUrl': data['profilePic'] ?? data['avatarUrl'] ?? '',
            }),
          );
        }
      }

      results.sort((a, b) {
        final streakCompare = b.streakDays.compareTo(a.streakDays);
        if (streakCompare != 0) return streakCompare;
        return b.totalHours.compareTo(a.totalHours);
      });

      final ranked = <LeaderboardEntryModel>[];
      for (var i = 0; i < results.length; i++) {
        final entry = results[i];
        ranked.add(
          LeaderboardEntryModel(
            id: entry.id,
            name: entry.name,
            rank: i + 1,
            streakDays: entry.streakDays,
            totalHours: entry.totalHours,
            avatarUrl: entry.avatarUrl,
          ),
        );
      }

      return ranked.take(limit).toList();
    } catch (e) {
      debugPrint('getLeaderboard failed: $e');
      rethrow;
    }
  }

  @override
  Future<LeaderboardEntryModel> getCurrentUserRank() async {
    try {
      final user = _auth.currentUser;
      debugPrint('getCurrentUserRank auth uid: ${user?.uid}');

      if (user == null) {
        throw Exception('User not signed in');
      }

      final uid = user.uid;

      final userDoc = await _publicUsers.doc(uid).get();
      if (!userDoc.exists) {
        throw Exception('Current user public profile not found');
      }

      final userData = userDoc.data()!;

      final leaderboard = await getLeaderboard(limit: 1000);
      final index = leaderboard.indexWhere((entry) => entry.id == uid);

      if (index != -1) {
        return leaderboard[index];
      }

      return LeaderboardEntryModel(
        id: uid,
        name: userData['username'] ?? userData['name'] ?? '',
        rank: 0,
        streakDays: (userData['currentStreak'] ?? 0) as int,
        totalHours: (userData['totalProductiveHours'] ?? 0) as int,
        avatarUrl: userData['profilePic'] ?? userData['avatarUrl'] ?? '',
      );
    } catch (e) {
      debugPrint('getCurrentUserRank failed: $e');
      rethrow;
    }
  }

  @override
  Future<List<LeaderboardEntryModel>> searchUsers(String query) async {
    try {
      final trimmed = query.trim().toLowerCase();

      if (trimmed.isEmpty) return [];

      final currentUser = _auth.currentUser;
      if (currentUser == null) {
        throw Exception('User not signed in');
      }

      final snap = await _publicUsers
          .where('usernameLower', isGreaterThanOrEqualTo: trimmed)
          .where('usernameLower', isLessThanOrEqualTo: '$trimmed\uf8ff')
          .limit(20)
          .get();

      final currentUid = currentUser.uid;

      return snap.docs.where((doc) => doc.id != currentUid).map((doc) {
        final data = doc.data();
        return LeaderboardEntryModel.fromMap({
          'id': doc.id,
          'name': data['username'] ?? '',
          'rank': 0,
          'streakDays': (data['currentStreak'] ?? 0) as int,
          'totalHours': (data['totalProductiveHours'] ?? 0) as int,
          'avatarUrl': data['profilePic'] ?? '',
        });
      }).toList();
    } catch (e) {
      debugPrint('searchUsers failed: $e');
      rethrow;
    }
  }

  @override
  Future<void> sendFriendRequest(String targetUid) async {
    try {
      final currentUser = _auth.currentUser;
      if (currentUser == null) {
        throw Exception('User not signed in');
      }
      final currentUid = currentUser.uid;
      if (currentUid == targetUid) {
        throw Exception('Cannot send friend request to yourself');
      }
      final alreadyFriend = await _friendsRef(currentUid).doc(targetUid).get();
      if (alreadyFriend.exists) return;
      final outgoingRef = _users
          .doc(currentUid)
          .collection('sentRequests')
          .doc(targetUid);
      // Prevent duplicate request sends
      final existingOutgoing = await outgoingRef.get();
      if (existingOutgoing.exists) return;
      final incomingRef = _friendRequestsRef(targetUid).doc(currentUid);
      final currentUserDoc = await _users.doc(currentUid).get();
      final publicUserDoc = await _publicUsers.doc(currentUid).get();
      final usersData = currentUserDoc.data() ?? const <String, dynamic>{};
      final publicData = publicUserDoc.data() ?? const <String, dynamic>{};
      final username =
          usersData['username'] ??
          publicData['username'] ??
          currentUser.displayName ??
          '';
      final profilePic =
          usersData['profilePic'] ??
          publicData['profilePic'] ??
          currentUser.photoURL ??
          '';
      final batch = _firestore.batch();
      // Target user's inbox
      batch.set(incomingRef, {
        'uid': currentUid,
        'username': username,
        'profilePic': profilePic,
        'createdAt': FieldValue.serverTimestamp(),
      });
      // Sender's outbox mirror
      batch.set(outgoingRef, {
        'uid': targetUid,
        'createdAt': FieldValue.serverTimestamp(),
      });
      await batch.commit();
    } catch (e) {
      debugPrint('sendFriendRequest failed: $e');
      rethrow;
    }
  }
}
