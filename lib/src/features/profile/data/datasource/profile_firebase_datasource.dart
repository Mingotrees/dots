import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../models/suggested_user_model.dart';
import '../models/friend_model.dart';
import '../models/friend_request_model.dart';
import '../models/profile_activity_model.dart';
import '../models/profile_statistics_model.dart';

class ProfileFirebaseDatasource {
  final FirebaseFirestore firestore;
  final FirebaseAuth auth;

  ProfileFirebaseDatasource({required this.firestore, required this.auth});

  String get currentUid {
    final user = auth.currentUser;

    if (user == null) {
      throw Exception('No logged in user');
    }

    return user.uid;
  }

  Future<List<ProfileActivityModel>> getActivities() async {
    final snapshot = await firestore
        .collection('users')
        .doc(currentUid)
        .collection('activities')
        .orderBy('createdAt', descending: true)
        .get();

    return snapshot.docs
        .map((doc) => ProfileActivityModel.fromFirestore(doc))
        .toList();
  }

  Future<ProfileStatisticsModel> getStatistics() async {
    final doc = await firestore
        .collection('users')
        .doc(currentUid)
        .collection('statistics')
        .doc('main')
        .get();

    if (!doc.exists) {
      return const ProfileStatisticsModel(
        totalActivities: 0,
        totalFriends: 0,
        totalStudyTimeMinutes: 0,
        currentStreak: 0,
        longestStreak: 0,
        completedSessions: 0,
      );
    }

    return ProfileStatisticsModel.fromMap(doc.data() ?? {});
  }

  Future<List<FriendModel>> getFriends() async {
    final friendsSnapshot = await firestore
        .collection('users')
        .doc(currentUid)
        .collection('friends')
        .get();

    final friends = <FriendModel>[];

    for (final friendDoc in friendsSnapshot.docs) {
      final friendUid = friendDoc.id;

      final userDoc = await firestore
          .collection('publicUsers')
          .doc(friendUid)
          .get();

      if (userDoc.exists) {
        final friendData = friendDoc.data();

        friends.add(
          FriendModel.fromUserDocument(
            userDoc,
            mutualCount: friendData['mutualCount'] ?? 0,
          ),
        );
      }
    }

    return friends;
  }

  Future<List<FriendRequestModel>> getFriendRequests() async {
    final requestsSnapshot = await firestore
        .collection('users')
        .doc(currentUid)
        .collection('friendRequests')
        .orderBy('createdAt', descending: true)
        .get();
    final requests = <FriendRequestModel>[];
    for (final requestDoc in requestsSnapshot.docs) {
      final requesterUid = requestDoc.id;
      final userDoc = await firestore
          .collection('publicUsers')
          .doc(requesterUid)
          .get();
      if (userDoc.exists) {
        requests.add(
          FriendRequestModel.fromUserDocument(
            userDoc,
            requestData: requestDoc.data(),
            mutualCount: requestDoc.data()['mutualCount'] ?? 0,
          ),
        );
      }
    }
    return requests;
  }

  Future<void> acceptRequest(String requesterUid) async {
    final batch = firestore.batch();
    // My side friend doc
    final myFriendRef = firestore
        .collection('users')
        .doc(currentUid)
        .collection('friends')
        .doc(requesterUid);
    // Their side mirror friend doc
    final theirFriendRef = firestore
        .collection('users')
        .doc(requesterUid)
        .collection('friends')
        .doc(currentUid);
    // Incoming request on my side
    final incomingRequestRef = firestore
        .collection('users')
        .doc(currentUid)
        .collection('friendRequests')
        .doc(requesterUid);
    // Outgoing request on their side (cleanup)
    final theirSentRequestRef = firestore
        .collection('users')
        .doc(requesterUid)
        .collection('sentRequests')
        .doc(currentUid);
    final now = FieldValue.serverTimestamp();
    batch.set(myFriendRef, {'uid': requesterUid, 'createdAt': now});
    batch.set(theirFriendRef, {'uid': currentUid, 'createdAt': now});
    batch.delete(incomingRequestRef);
    batch.delete(theirSentRequestRef);
    await batch.commit();
  }

  Future<void> rejectRequest(String requesterUid) async {
    final batch = firestore.batch();
    final requestRef = firestore
        .collection('users')
        .doc(currentUid)
        .collection('friendRequests')
        .doc(requesterUid);
    final requesterSentRequestRef = firestore
        .collection('users')
        .doc(requesterUid)
        .collection('sentRequests')
        .doc(currentUid);
    batch.delete(requestRef);
    batch.delete(requesterSentRequestRef);
    await batch.commit();
  }

  Future<void> removeFriend(String friendUid) async {
    final batch = firestore.batch();
    final currentUserFriendRef = firestore
        .collection('users')
        .doc(currentUid)
        .collection('friends')
        .doc(friendUid);
    final otherUserFriendRef = firestore
        .collection('users')
        .doc(friendUid)
        .collection('friends')
        .doc(currentUid);
    batch.delete(currentUserFriendRef);
    batch.delete(otherUserFriendRef);
    await batch.commit();
  }

  Future<List<SuggestedUserModel>> getPeopleYouMayKnow() async {
    final me = currentUid;
    final friendsSnap = await firestore
        .collection('users')
        .doc(me)
        .collection('friends')
        .get();
    final incomingRequestsSnap = await firestore
        .collection('users')
        .doc(me)
        .collection('friendRequests')
        .get();
    final outgoingRequestsSnap = await firestore
        .collection('users')
        .doc(me)
        .collection('sentRequests')
        .get();
    final excluded = <String>{me};
    for (final d in friendsSnap.docs) {
      excluded.add(d.id);
    }
    for (final d in incomingRequestsSnap.docs) {
      excluded.add(d.id);
    }
    for (final d in outgoingRequestsSnap.docs) {
      excluded.add(d.id); // target uid
    }
    final publicUsersSnap = await firestore
        .collection('publicUsers')
        .limit(30)
        .get();
    final results = <SuggestedUserModel>[];
    for (final doc in publicUsersSnap.docs) {
      if (excluded.contains(doc.id)) continue;
      results.add(SuggestedUserModel.fromMap(doc.id, doc.data()));
      if (results.length >= 10) break;
    }
    return results;
  }
}
