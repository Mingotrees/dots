import 'package:dots/app_entry.dart';
import 'package:dots/src/features/authentication/domain/repositories/auth_repository.dart';
import 'package:dots/src/features/authentication/presentation/pages/login_page.dart';
import 'package:flutter/material.dart';

class MyApp extends StatelessWidget {
  final AuthRepository authRepository;

  const MyApp({
    super.key,
    required this.authRepository,
    });

   @override
  Widget build(BuildContext context) {
    const String appTitle = 'dots';
    return MaterialApp(
      title: appTitle,
      home: AppEntry(authRepository: authRepository),
    );
  }
}