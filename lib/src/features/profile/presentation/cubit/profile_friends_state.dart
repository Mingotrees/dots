import '../../domain/entities/friend.dart';
import '../../domain/entities/friend_request.dart';

class ProfileFriendsState {
  final bool isLoading;
  final List<FriendRequest> requests;
  final List<Friend> friends;
  final String? errorMessage;

  const ProfileFriendsState({
    this.isLoading = false,
    this.requests = const [],
    this.friends = const [],
    this.errorMessage,
  });

  ProfileFriendsState copyWith({
    bool? isLoading,
    List<FriendRequest>? requests,
    List<Friend>? friends,
    String? errorMessage,
  }) {
    return ProfileFriendsState(
      isLoading: isLoading ?? this.isLoading,
      requests: requests ?? this.requests,
      friends: friends ?? this.friends,
      errorMessage: errorMessage,
    );
  }
}
