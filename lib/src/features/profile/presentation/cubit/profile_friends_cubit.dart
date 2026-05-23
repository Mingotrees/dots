import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/usecases/accept_request.dart';
import '../../domain/usecases/get_friend_requests.dart';
import '../../domain/usecases/get_friends.dart';
import '../../domain/usecases/reject_request.dart';
import '../../domain/usecases/remove_friend.dart';
import 'profile_friends_state.dart';

class ProfileFriendsCubit extends Cubit<ProfileFriendsState> {
  final GetFriendRequests getFriendRequests;
  final GetFriends getFriends;
  final AcceptRequest acceptRequestUseCase;
  final RejectRequest rejectRequestUseCase;
  final RemoveFriend removeFriendUseCase;

  ProfileFriendsCubit({
    required this.getFriendRequests,
    required this.getFriends,
    required this.acceptRequestUseCase,
    required this.rejectRequestUseCase,
    required this.removeFriendUseCase,
  }) : super(const ProfileFriendsState());

  Future<void> load() async {
    emit(state.copyWith(isLoading: true, errorMessage: null));

    try {
      final requests = await getFriendRequests();
      final friends = await getFriends();

      emit(
        state.copyWith(isLoading: false, requests: requests, friends: friends),
      );
    } catch (e) {
      emit(state.copyWith(isLoading: false, errorMessage: e.toString()));
    }
  }

  Future<void> acceptRequest(String uid) async {
    await acceptRequestUseCase(uid);
    await load();
  }

  Future<void> rejectRequest(String uid) async {
    await rejectRequestUseCase(uid);
    await load();
  }

  Future<void> removeFriend(String uid) async {
    await removeFriendUseCase(uid);
    await load();
  }
}
