import 'package:dots/src/features/authentication/data/datasources/user_profile_datasource.dart';
import 'package:dots/src/features/authentication/data/repositories/user_profile_repository_impl.dart';
import 'package:dots/src/features/authentication/presentation/bloc/user_profile_cubit.dart';
import 'package:dots/src/features/homepage/data/datasources/streak_datasource.dart';
import 'package:dots/src/features/homepage/data/repositories/streak_repository_impl.dart';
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
  final userProfileDatasource = UserProfileDatasource();
  final userProfileRepository = UserProfileRepositoryImpl(userProfileDatasource);
  final streakDatasource = FirebaseStreakDatasource();
  final streakRepository = StreakRepositoryImpl(streakDatasource);

  runApp(
    MultiRepositoryProvider(
      providers: [
        RepositoryProvider<StreakRepository>.value(value: streakRepository),
      ],
      child: MultiBlocProvider(
        providers: [
          BlocProvider(
            create: (_) => OnboardingBloc()..add(const OnboardingCheckRequested()),
          ),
          BlocProvider(
            create: (_) => AuthBloc(authRepository)..add(const AuthStarted()),
          ),
          BlocProvider(
            create: (_) => UserProfileCubit(userProfileRepository)
          )
        ],
        child: const MyApp(),
      ),
    )
  );
}