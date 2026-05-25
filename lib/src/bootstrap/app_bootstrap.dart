import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:dots/app.dart';
import 'package:dots/src/features/authentication/authentication.dart';
import 'package:dots/src/features/authentication/data/datasources/firebase_auth_datasource.dart';
import 'package:dots/src/features/authentication/data/datasources/user_profile_datasource.dart';
import 'package:dots/src/features/authentication/data/repositories/auth_repository_impl.dart';
import 'package:dots/src/features/authentication/data/repositories/user_profile_repository_impl.dart';
import 'package:dots/src/features/authentication/presentation/bloc/user_profile_cubit.dart';
import 'package:dots/src/features/calendar/calendar.dart';
import 'package:dots/src/features/homepage/data/datasources/firebase_streak_datasource.dart';
import 'package:dots/src/features/homepage/data/datasources/firebase_timer_datasource.dart';
import 'package:dots/src/features/homepage/data/repositories/streak_repository_impl.dart';
import 'package:dots/src/features/homepage/data/repositories/timer_repository_impl.dart';
import 'package:dots/src/features/homepage/domain/repositories/streak_repository.dart';
import 'package:dots/src/features/homepage/domain/repositories/timer_repository.dart';
import 'package:dots/src/features/homepage/homepage.dart';
import 'package:dots/src/features/onboarding/bloc/onboarding_bloc.dart';
import 'package:dots/src/features/onboarding/bloc/onboarding_event.dart';
import 'package:dots/src/features/profile/data/datasource/profile_firebase_datasource.dart';
import 'package:dots/src/features/profile/data/repositories/profile_repository_impl.dart';
import 'package:dots/src/features/profile/domain/repositories/profile_repository.dart';
import 'package:dots/src/features/profile/domain/usecases/accept_request.dart';
import 'package:dots/src/features/profile/domain/usecases/get_friend_requests.dart';
import 'package:dots/src/features/profile/domain/usecases/get_friends.dart';
import 'package:dots/src/features/profile/domain/usecases/get_people_you_may_know.dart';
import 'package:dots/src/features/profile/domain/usecases/get_profile_activities.dart';
import 'package:dots/src/features/profile/domain/usecases/get_profile_statistics.dart';
import 'package:dots/src/features/profile/domain/usecases/reject_request.dart';
import 'package:dots/src/features/profile/domain/usecases/remove_friend.dart';
import 'package:dots/src/features/socials/data/datasources/firebase_socials_datasource.dart';
import 'package:dots/src/features/socials/data/repositories/socials_repository_impl.dart';
import 'package:dots/src/features/socials/domain/repositories/socials_repository.dart';
import 'package:dots/src/features/socials/domain/usecases/get_current_user_rank.dart';
import 'package:dots/src/features/socials/domain/usecases/get_leaderboard.dart';
import 'package:dots/src/features/socials/domain/usecases/search_users.dart';
import 'package:dots/src/features/socials/domain/usecases/send_friend_request.dart';
import 'package:dots/src/features/settings/data/datasources/settings_local_datasource.dart';
import 'package:dots/src/features/settings/data/datasources/notification_datasource.dart';
import 'package:dots/src/features/settings/data/repositories/notification_repository_impl.dart';
import 'package:dots/src/features/settings/domain/repositories/notification_repository.dart';
import 'package:dots/src/features/settings/data/repositories/settings_repository_impl.dart';
import 'package:dots/src/features/settings/domain/repositories/settings_repository.dart';
import 'package:dots/src/features/settings/domain/usecases/initialize_notifications.dart';
import 'package:dots/src/features/settings/domain/usecases/get_settings_preferences.dart';
import 'package:dots/src/features/settings/domain/usecases/update_push_notifications.dart';
import 'package:dots/src/features/settings/domain/usecases/update_settings_preferences.dart';
import 'package:dots/src/features/settings/domain/usecases/update_weekly_summary.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AppBootstrap {
  AppBootstrap._({
    required this.watchAuthState,
    required this.signInWithEmailAndPassword,
    required this.signUpWithEmailAndPassword,
    required this.signInWithGoogle,
    required this.signInWithFacebook,
    required this.sendPasswordResetEmail,
    required this.signOut,
    required this.readUserProfile,
    required this.updateUsername,
    required this.checkUsernameAvailability,
    required this.streakRepository,
    required this.getStreakSummary,
    required this.validateStreakOnAppOpen,
    required this.recordActiveSession,
    required this.timerRepository,
    required this.getTimers,
    required this.upsertTimer,
    required this.deleteTimer,
    required this.setDefaultTimer,
    required this.unsetDefaultTimer,
    required this.calendarRepository,
    required this.getTasksForMonth,
    required this.getTaskTabs,
    required this.createTaskTab,
    required this.toggleTaskCompletion,
    required this.upsertTask,
    required this.socialsRepository,
    required this.getLeaderboard,
    required this.getCurrentUserRank,
    required this.searchUsers,
    required this.sendFriendRequest,
    required this.profileRepository,
    required this.getProfileActivities,
    required this.getProfileStatistics,
    required this.getPeopleYouMayKnow,
    required this.getFriends,
    required this.getFriendRequests,
    required this.acceptRequest,
    required this.rejectRequest,
    required this.removeFriend,
    required this.settingsRepository,
    required this.getSettingsPreferences,
    required this.updateSettingsPreferences,
    required this.notificationRepository,
    required this.initializeNotifications,
    required this.updatePushNotifications,
    required this.updateWeeklySummary,
  });
  final WatchAuthState watchAuthState;
  final SignInWithEmailAndPassword signInWithEmailAndPassword;
  final SignUpWithEmailAndPassword signUpWithEmailAndPassword;
  final SignInWithGoogle signInWithGoogle;
  final SignInWithFacebook signInWithFacebook;
  final SendPasswordResetEmail sendPasswordResetEmail;
  final SignOut signOut;
  final ReadUserProfile readUserProfile;
  final UpdateUsername updateUsername;
  final CheckUsernameAvailability checkUsernameAvailability;
  // Streak
  final StreakRepository streakRepository;
  final GetStreakSummary getStreakSummary;
  final ValidateStreakOnAppOpen validateStreakOnAppOpen;
  final RecordActiveSession recordActiveSession;
  // Timer
  final TimerRepository timerRepository;
  final GetTimers getTimers;
  final UpsertTimer upsertTimer;
  final DeleteTimer deleteTimer;
  final SetDefaultTimer setDefaultTimer;
  final UnsetDefaultTimer unsetDefaultTimer;
  // Calendar
  final CalendarRepository calendarRepository;
  final GetTasksForMonth getTasksForMonth;
  final GetTaskTabs getTaskTabs;
  final CreateTaskTab createTaskTab;
  final ToggleTaskCompletion toggleTaskCompletion;
  final UpsertTask upsertTask;
  // Socials
  final SocialsRepository socialsRepository;
  final GetLeaderboard getLeaderboard;
  final GetCurrentUserRank getCurrentUserRank;
  final SearchUsers searchUsers;
  final SendFriendRequest sendFriendRequest;
  // Profile
  final ProfileRepository profileRepository;
  final GetProfileActivities getProfileActivities;
  final GetProfileStatistics getProfileStatistics;
  final GetPeopleYouMayKnow getPeopleYouMayKnow;
  final GetFriends getFriends;
  final GetFriendRequests getFriendRequests;
  final AcceptRequest acceptRequest;
  final RejectRequest rejectRequest;
  final RemoveFriend removeFriend;
  // Settings
  final SettingsRepository settingsRepository;
  final GetSettingsPreferences getSettingsPreferences;
  final UpdateSettingsPreferences updateSettingsPreferences;
  final NotificationRepository notificationRepository;
  final InitializeNotifications initializeNotifications;
  final UpdatePushNotifications updatePushNotifications;
  final UpdateWeeklySummary updateWeeklySummary;
  static Future<AppBootstrap> create() async {
    final firebaseDatasource = FirebaseAuthDatasource();
    final authRepository = AuthRepositoryImpl(firebaseDatasource);
    final watchAuthState = WatchAuthState(authRepository);
    final signInWithEmailAndPassword = SignInWithEmailAndPassword(
      authRepository,
    );
    final sendPasswordResetEmail = SendPasswordResetEmail(authRepository);
    final signUpWithEmailAndPassword = SignUpWithEmailAndPassword(
      authRepository,
    );
    final signInWithGoogle = SignInWithGoogle(authRepository);
    final signInWithFacebook = SignInWithFacebook(authRepository);
    final signOut = SignOut(authRepository);
    final userProfileDatasource = UserProfileDatasource();
    final userProfileRepository = UserProfileRepositoryImpl(
      userProfileDatasource,
    );
    final readUserProfile = ReadUserProfile(userProfileRepository);
    final updateUsername = UpdateUsername(userProfileRepository);
    final checkUsernameAvailability =
      CheckUsernameAvailability(userProfileRepository);
    final streakDatasource = FirebaseStreakDatasource();
    final streakRepository = StreakRepositoryImpl(streakDatasource);
    final getStreakSummary = GetStreakSummary(streakRepository);
    final validateStreakOnAppOpen = ValidateStreakOnAppOpen(streakRepository);
    final recordActiveSession = RecordActiveSession(streakRepository);
    final timerDatasource = FirebaseTimerDatasource();
    final timerRepository = TimerRepositoryImpl(timerDatasource);
    final getTimers = GetTimers(timerRepository);
    final upsertTimer = UpsertTimer(timerRepository);
    final deleteTimer = DeleteTimer(timerRepository);
    final setDefaultTimer = SetDefaultTimer(timerRepository);
    final unsetDefaultTimer = UnsetDefaultTimer(timerRepository);
    final calendarDatasource = FirebaseCalendarTaskDatasource();
    final calendarRepository = CalendarRepositoryImpl(calendarDatasource);
    final getTasksForMonth = GetTasksForMonth(calendarRepository);
    final getTaskTabs = GetTaskTabs(calendarRepository);
    final createTaskTab = CreateTaskTab(calendarRepository);
    final toggleTaskCompletion = ToggleTaskCompletion(calendarRepository);
    final upsertTask = UpsertTask(calendarRepository);
    final socialsDatasource = FirebaseSocialsDatasource();
    final socialsRepository = SocialsRepositoryImpl(socialsDatasource);
    final getLeaderboard = GetLeaderboard(socialsRepository);
    final getCurrentUserRank = GetCurrentUserRank(socialsRepository);
    final searchUsers = SearchUsers(socialsRepository);
    final sendFriendRequest = SendFriendRequest(socialsRepository);
    final profileDatasource = ProfileFirebaseDatasource(
      firestore: FirebaseFirestore.instance,
      auth: FirebaseAuth.instance,
    );

    final profileRepository = ProfileRepositoryImpl(
      datasource: profileDatasource,
    );
    final getProfileActivities = GetProfileActivities(profileRepository);
    final getProfileStatistics = GetProfileStatistics(profileRepository);
    final getPeopleYouMayKnow = GetPeopleYouMayKnow(profileRepository);
    final getFriends = GetFriends(profileRepository);
    final getFriendRequests = GetFriendRequests(profileRepository);
    final acceptRequest = AcceptRequest(profileRepository);
    final rejectRequest = RejectRequest(profileRepository);
    final removeFriend = RemoveFriend(profileRepository);
    final prefs = await SharedPreferences.getInstance();
    final settingsDatasource = SettingsLocalDatasource(prefs);
    final settingsRepository = SettingsRepositoryImpl(settingsDatasource);
    final getSettingsPreferences = GetSettingsPreferences(settingsRepository);
    final updateSettingsPreferences = UpdateSettingsPreferences(
      settingsRepository,
    );
    final notificationDatasource = NotificationDatasource();
    final notificationRepository = NotificationRepositoryImpl(
      notificationDatasource,
    );
    final initializeNotifications = InitializeNotifications(
      notificationRepository,
    );
    final updatePushNotifications = UpdatePushNotifications(
      notificationRepository,
    );
    final updateWeeklySummary = UpdateWeeklySummary(
      notificationRepository,
    );
    return AppBootstrap._(
      watchAuthState: watchAuthState,
      signInWithEmailAndPassword: signInWithEmailAndPassword,
      signUpWithEmailAndPassword: signUpWithEmailAndPassword,
      signInWithGoogle: signInWithGoogle,
      signInWithFacebook: signInWithFacebook,
      sendPasswordResetEmail: sendPasswordResetEmail,
      signOut: signOut,
      readUserProfile: readUserProfile,
      updateUsername: updateUsername,
      checkUsernameAvailability: checkUsernameAvailability,
      streakRepository: streakRepository,
      getStreakSummary: getStreakSummary,
      validateStreakOnAppOpen: validateStreakOnAppOpen,
      recordActiveSession: recordActiveSession,
      timerRepository: timerRepository,
      getTimers: getTimers,
      upsertTimer: upsertTimer,
      deleteTimer: deleteTimer,
      setDefaultTimer: setDefaultTimer,
      unsetDefaultTimer: unsetDefaultTimer,
      calendarRepository: calendarRepository,
      getTasksForMonth: getTasksForMonth,
      getTaskTabs: getTaskTabs,
      createTaskTab: createTaskTab,
      toggleTaskCompletion: toggleTaskCompletion,
      upsertTask: upsertTask,
      socialsRepository: socialsRepository,
      getLeaderboard: getLeaderboard,
      getCurrentUserRank: getCurrentUserRank,
      searchUsers: searchUsers,
      sendFriendRequest: sendFriendRequest,
      profileRepository: profileRepository,
      getProfileActivities: getProfileActivities,
      getProfileStatistics: getProfileStatistics,
      getPeopleYouMayKnow: getPeopleYouMayKnow,
      getFriends: getFriends,
      getFriendRequests: getFriendRequests,
      acceptRequest: acceptRequest,
      rejectRequest: rejectRequest,
      removeFriend: removeFriend,
      settingsRepository: settingsRepository,
      getSettingsPreferences: getSettingsPreferences,
      updateSettingsPreferences: updateSettingsPreferences,
      notificationRepository: notificationRepository,
      initializeNotifications: initializeNotifications,
      updatePushNotifications: updatePushNotifications,
      updateWeeklySummary: updateWeeklySummary,
    );
  }

  Widget buildApp() {
    return MultiRepositoryProvider(
      providers: [
        RepositoryProvider<CalendarRepository>.value(value: calendarRepository),
        RepositoryProvider<StreakRepository>.value(value: streakRepository),
        RepositoryProvider<TimerRepository>.value(value: timerRepository),
        RepositoryProvider<GetTasksForMonth>.value(value: getTasksForMonth),
        RepositoryProvider<GetTaskTabs>.value(value: getTaskTabs),
        RepositoryProvider<CreateTaskTab>.value(value: createTaskTab),
        RepositoryProvider<ToggleTaskCompletion>.value(
          value: toggleTaskCompletion,
        ),
        RepositoryProvider<UpsertTask>.value(value: upsertTask),
        RepositoryProvider<GetStreakSummary>.value(value: getStreakSummary),
        RepositoryProvider<ValidateStreakOnAppOpen>.value(
          value: validateStreakOnAppOpen,
        ),
        RepositoryProvider<RecordActiveSession>.value(
          value: recordActiveSession,
        ),
        RepositoryProvider<GetTimers>.value(value: getTimers),
        RepositoryProvider<UpsertTimer>.value(value: upsertTimer),
        RepositoryProvider<DeleteTimer>.value(value: deleteTimer),
        RepositoryProvider<SetDefaultTimer>.value(value: setDefaultTimer),
        RepositoryProvider<UnsetDefaultTimer>.value(value: unsetDefaultTimer),
        RepositoryProvider<SocialsRepository>.value(value: socialsRepository),
        RepositoryProvider<GetLeaderboard>.value(value: getLeaderboard),
        RepositoryProvider<GetCurrentUserRank>.value(value: getCurrentUserRank),
        RepositoryProvider<SearchUsers>.value(value: searchUsers),
        RepositoryProvider<SendFriendRequest>.value(value: sendFriendRequest),
        RepositoryProvider<ProfileRepository>.value(value: profileRepository),
        RepositoryProvider<GetProfileActivities>.value(
          value: getProfileActivities,
        ),
        RepositoryProvider<GetProfileStatistics>.value(
          value: getProfileStatistics,
        ),
        RepositoryProvider<GetPeopleYouMayKnow>.value(
          value: getPeopleYouMayKnow,
        ),
        RepositoryProvider<GetFriends>.value(value: getFriends),
        RepositoryProvider<GetFriendRequests>.value(value: getFriendRequests),
        RepositoryProvider<AcceptRequest>.value(value: acceptRequest),
        RepositoryProvider<RejectRequest>.value(value: rejectRequest),
        RepositoryProvider<RemoveFriend>.value(value: removeFriend),
        RepositoryProvider<SettingsRepository>.value(
          value: settingsRepository,
        ),
        RepositoryProvider<GetSettingsPreferences>.value(
          value: getSettingsPreferences,
        ),
        RepositoryProvider<UpdateSettingsPreferences>.value(
          value: updateSettingsPreferences,
        ),
        RepositoryProvider<UpdateUsername>.value(value: updateUsername),
        RepositoryProvider<CheckUsernameAvailability>.value(
          value: checkUsernameAvailability,
        ),
        RepositoryProvider<NotificationRepository>.value(
          value: notificationRepository,
        ),
        RepositoryProvider<InitializeNotifications>.value(
          value: initializeNotifications,
        ),
        RepositoryProvider<UpdatePushNotifications>.value(
          value: updatePushNotifications,
        ),
        RepositoryProvider<UpdateWeeklySummary>.value(
          value: updateWeeklySummary,
        ),
      ],
      child: MultiBlocProvider(
        providers: [
          BlocProvider(
            create: (_) =>
                OnboardingBloc()..add(const OnboardingCheckRequested()),
          ),
          BlocProvider(
            create: (_) => AuthBloc(
              watchAuthState: watchAuthState,
              signInWithEmailAndPassword: signInWithEmailAndPassword,
              signUpWithEmailAndPassword: signUpWithEmailAndPassword,
              signInWithGoogle: signInWithGoogle,
              signInWithFacebook: signInWithFacebook,
              sendPasswordResetEmail: sendPasswordResetEmail,
              signOut: signOut,
            )..add(const AuthStarted()),
          ),
          BlocProvider(create: (_) => UserProfileCubit(readUserProfile)),
        ],
        child: const MyApp(),
      ),
    );
  }
}
