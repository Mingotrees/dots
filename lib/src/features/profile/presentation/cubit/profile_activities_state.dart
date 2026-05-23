import '../../domain/entities/profile_activity.dart';
import '../../domain/entities/suggested_user.dart';

class ProfileActivitiesState {
  final bool isLoading;
  final List<ProfileActivity> activities;
  final List<SuggestedUser> suggestions;
  final Set<String> sendingRequestIds;
  final Set<String> sentRequestIds;
  final String? errorMessage;
  const ProfileActivitiesState({
    this.isLoading = false,
    this.activities = const [],
    this.suggestions = const [],
    this.sendingRequestIds = const {},
    this.sentRequestIds = const {},
    this.errorMessage,
  });
  ProfileActivitiesState copyWith({
    bool? isLoading,
    List<ProfileActivity>? activities,
    List<SuggestedUser>? suggestions,
    Set<String>? sendingRequestIds,
    Set<String>? sentRequestIds,
    String? errorMessage,
  }) {
    return ProfileActivitiesState(
      isLoading: isLoading ?? this.isLoading,
      activities: activities ?? this.activities,
      suggestions: suggestions ?? this.suggestions,
      sendingRequestIds: sendingRequestIds ?? this.sendingRequestIds,
      sentRequestIds: sentRequestIds ?? this.sentRequestIds,
      errorMessage: errorMessage,
    );
  }
}
