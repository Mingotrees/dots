import '../entities/friend.dart';
import '../entities/friend_request.dart';
import '../entities/profile_activity.dart';
import '../entities/profile_statistics.dart';
import '../entities/suggested_user.dart';

abstract class ProfileRepository {
  Future<List<ProfileActivity>> getActivities();

  Future<ProfileStatistics> getStatistics();

  Future<List<Friend>> getFriends();

  Future<List<FriendRequest>> getFriendRequests();

  Future<void> acceptRequest(String requesterUid);

  Future<void> rejectRequest(String requesterUid);

  Future<void> removeFriend(String friendUid);

  Future<List<SuggestedUser>> getPeopleYouMayKnow();
}
