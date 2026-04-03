import 'package:dots/src/features/authentication/data/datasources/user_profile_datasource.dart';
import 'package:dots/src/features/authentication/data/repositories/user_profile_repository_impl.dart';
import 'package:dots/src/features/authentication/presentation/bloc/user_profile_cubit.dart';
import 'package:dots/src/features/calendar/calendar.dart';
import 'package:dots/src/features/homepage/data/datasources/streak_datasource.dart';
import 'package:dots/src/features/homepage/data/repositories/streak_repository_impl.dart';
import 'package:dots/src/features/homepage/homepage.dart';
import 'package:dots/src/features/homepage/domain/repositories/streak_repository.dart';
import 'package:dots/src/utils/app_bloc_observer.dart';
import 'package:dots/src/features/authentication/authentication.dart';
import 'package:dots/src/features/onboarding/bloc/onboarding_bloc.dart';
import 'package:dots/src/features/onboarding/bloc/onboarding_event.dart';
import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'firebase_options.dart';
import 'package:dots/app.dart';
import 'package:dots/src/features/authentication/data/datasources/firebase_auth_datasource.dart';
import 'package:dots/src/features/authentication/data/repositories/auth_repository_impl.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter/services.dart';

void main() async{
  WidgetsFlutterBinding.ensureInitialized();
  
  Bloc.observer = AppBlocObserver();
  
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  
  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown
  ]);

  await GoogleSignIn.instance.initialize();

  final firebaseDatasource = FirebaseAuthDatasource();
  final authRepository = AuthRepositoryImpl(firebaseDatasource);
  final watchAuthState = WatchAuthState(authRepository);
  final signInWithEmailAndPassword = SignInWithEmailAndPassword(authRepository);
  final signUpWithEmailAndPassword = SignUpWithEmailAndPassword(authRepository);
  final signInWithGoogle = SignInWithGoogle(authRepository);
  final signInWithFacebook = SignInWithFacebook(authRepository);
  final signOut = SignOut(authRepository);
  final userProfileDatasource = UserProfileDatasource();
  final userProfileRepository = UserProfileRepositoryImpl(userProfileDatasource);
  final readUserProfile = ReadUserProfile(userProfileRepository);
  final streakDatasource = FirebaseStreakDatasource();
  final streakRepository = StreakRepositoryImpl(streakDatasource);
  final getStreakSummary = GetStreakSummary(streakRepository);
  final recordActiveSession = RecordActiveSession(streakRepository);
  final calendarRepository = CalendarRepositoryImpl();
  final getTasksForMonth = GetTasksForMonth(calendarRepository);
  final toggleTaskCompletion = ToggleTaskCompletion(calendarRepository);
  final upsertTask = UpsertTask(calendarRepository);

  runApp(
    MultiRepositoryProvider(
      providers: [
        RepositoryProvider<CalendarRepository>.value(value: calendarRepository),
        RepositoryProvider<StreakRepository>.value(value: streakRepository),
        RepositoryProvider<GetTasksForMonth>.value(value: getTasksForMonth),
        RepositoryProvider<ToggleTaskCompletion>.value(value: toggleTaskCompletion),
        RepositoryProvider<UpsertTask>.value(value: upsertTask),
        RepositoryProvider<GetStreakSummary>.value(value: getStreakSummary),
        RepositoryProvider<RecordActiveSession>.value(value: recordActiveSession),
      ],
      child: MultiBlocProvider(
        providers: [
          BlocProvider(
            create: (_) => OnboardingBloc()..add(const OnboardingCheckRequested()),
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
          BlocProvider(
            create: (_) => UserProfileCubit(readUserProfile)
          )
        ],
        child: const MyApp(),
      ),
    )
  );
}