import '../../domain/entities/friend.dart';
import '../../domain/entities/friend_request.dart';
import '../../domain/entities/profile_activity.dart';
import '../../domain/entities/profile_statistics.dart';
import '../../domain/repositories/profile_repository.dart';
import '../datasource/profile_firebase_datasource.dart';
import '../../domain/entities/suggested_user.dart';

class ProfileRepositoryImpl implements ProfileRepository {
  final ProfileFirebaseDatasource datasource;

  ProfileRepositoryImpl({required this.datasource});

  @override
  Future<List<ProfileActivity>> getActivities() {
    return datasource.getActivities();
  }

  @override
  Future<ProfileStatistics> getStatistics() {
    return datasource.getStatistics();
  }

  @override
  Future<List<Friend>> getFriends() {
    return datasource.getFriends();
  }

  @override
  Future<List<FriendRequest>> getFriendRequests() {
    return datasource.getFriendRequests();
  }

  @override
  Future<void> acceptRequest(String requesterUid) {
    return datasource.acceptRequest(requesterUid);
  }

  @override
  Future<void> rejectRequest(String requesterUid) {
    return datasource.rejectRequest(requesterUid);
  }

  @override
  Future<void> removeFriend(String friendUid) {
    return datasource.removeFriend(friendUid);
  }

  @override
  Future<List<SuggestedUser>> getPeopleYouMayKnow() {
    return datasource.getPeopleYouMayKnow();
  }
}
