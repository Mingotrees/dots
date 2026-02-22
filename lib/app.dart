import 'package:dots/src/features/authentication/presentation/bloc/auth_bloc.dart';
import 'package:dots/src/features/authentication/presentation/bloc/auth_state.dart';
import 'package:dots/src/features/authentication/presentation/pages/login_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key,});

   @override
  Widget build(BuildContext context) {
    const String appTitle = 'dots';
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: appTitle,
      home: BlocBuilder<AuthBloc, AuthState>(
        builder: (context, state) {
          if(state is AuthAuthenticated){
            return const Scaffold(
              body: Center(child: Text('Signed in')),
            );
          }

          return const LoginPage();
        }
      ),
    );
  }
}