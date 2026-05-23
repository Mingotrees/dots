import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../socials/domain/usecases/send_friend_request.dart';
import '../../domain/usecases/get_people_you_may_know.dart';
import '../../domain/usecases/get_profile_activities.dart';
import 'profile_activities_state.dart';

class ProfileActivitiesCubit extends Cubit<ProfileActivitiesState> {
  final GetProfileActivities getProfileActivities;
  final GetPeopleYouMayKnow getPeopleYouMayKnow;
  final SendFriendRequest sendFriendRequest;
  ProfileActivitiesCubit({
    required this.getProfileActivities,
    required this.getPeopleYouMayKnow,
    required this.sendFriendRequest,
  }) : super(const ProfileActivitiesState());
  Future<void> load() async {
    emit(state.copyWith(isLoading: true, errorMessage: null));
    try {
      final activities = await getProfileActivities();
      final suggestions = await getPeopleYouMayKnow();
      emit(
        state.copyWith(
          isLoading: false,
          activities: activities,
          suggestions: suggestions,
        ),
      );
    } catch (e) {
      emit(state.copyWith(isLoading: false, errorMessage: e.toString()));
    }
  }

  Future<void> addFriend(String uid) async {
    if (state.sendingRequestIds.contains(uid) ||
        state.sentRequestIds.contains(uid)) {
      return;
    }
    final nextSending = <String>{...state.sendingRequestIds, uid};
    emit(state.copyWith(sendingRequestIds: nextSending));
    try {
      await sendFriendRequest(uid);
      final updatedSending = <String>{...state.sendingRequestIds}..remove(uid);
      final updatedSent = <String>{...state.sentRequestIds, uid};
      emit(
        state.copyWith(
          sendingRequestIds: updatedSending,
          sentRequestIds: updatedSent,
        ),
      );
    } catch (_) {
      final updatedSending = <String>{...state.sendingRequestIds}..remove(uid);
      emit(state.copyWith(sendingRequestIds: updatedSending));
    }
  }
}
