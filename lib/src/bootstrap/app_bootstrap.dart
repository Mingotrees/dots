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
import 'package:dots/src/features/homepage/homepage.dart';
import 'package:dots/src/features/homepage/domain/repositories/streak_repository.dart';
import 'package:dots/src/features/homepage/domain/repositories/timer_repository.dart';
import 'package:dots/src/features/onboarding/bloc/onboarding_bloc.dart';
import 'package:dots/src/features/onboarding/bloc/onboarding_event.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AppBootstrap {
  AppBootstrap._({
    required this.watchAuthState,
    required this.signInWithEmailAndPassword,
    required this.signUpWithEmailAndPassword,
    required this.signInWithGoogle,
    required this.signInWithFacebook,
    required this.signOut,
    required this.readUserProfile,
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
  });

  final WatchAuthState watchAuthState;
  final SignInWithEmailAndPassword signInWithEmailAndPassword;
  final SignUpWithEmailAndPassword signUpWithEmailAndPassword;
  final SignInWithGoogle signInWithGoogle;
  final SignInWithFacebook signInWithFacebook;
  final SignOut signOut;
  final ReadUserProfile readUserProfile;

  final StreakRepository streakRepository;
  final GetStreakSummary getStreakSummary;
  final ValidateStreakOnAppOpen validateStreakOnAppOpen;
  final RecordActiveSession recordActiveSession;
  final TimerRepository timerRepository;
  final GetTimers getTimers;
  final UpsertTimer upsertTimer;
  final DeleteTimer deleteTimer;
  final SetDefaultTimer setDefaultTimer;
  final UnsetDefaultTimer unsetDefaultTimer;

  final CalendarRepository calendarRepository;
  final GetTasksForMonth getTasksForMonth;
  final GetTaskTabs getTaskTabs;
  final CreateTaskTab createTaskTab;
  final ToggleTaskCompletion toggleTaskCompletion;
  final UpsertTask upsertTask;

  static Future<AppBootstrap> create() async {
    final firebaseDatasource = FirebaseAuthDatasource();
    final authRepository = AuthRepositoryImpl(firebaseDatasource);

    final watchAuthState = WatchAuthState(authRepository);
    final signInWithEmailAndPassword = SignInWithEmailAndPassword(
      authRepository,
    );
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

    return AppBootstrap._(
      watchAuthState: watchAuthState,
      signInWithEmailAndPassword: signInWithEmailAndPassword,
      signUpWithEmailAndPassword: signUpWithEmailAndPassword,
      signInWithGoogle: signInWithGoogle,
      signInWithFacebook: signInWithFacebook,
      signOut: signOut,
      readUserProfile: readUserProfile,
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
