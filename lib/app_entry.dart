import 'package:dots/src/features/authentication/domain/entities/user.dart';
import 'package:flutter/material.dart';
import 'package:dots/src/features/authentication/domain/repositories/auth_repository.dart';
import 'package:dots/src/features/authentication/presentation/pages/login_page.dart';


class AppEntry extends StatefulWidget {
  final AuthRepository authRepository;

  const AppEntry({
     Key? key,
     required this.authRepository,
     }) : super(key: key);

  @override
  _AppEntryState createState() => _AppEntryState();
}

class _AppEntryState extends State<AppEntry> {


  @override
  Widget build(BuildContext context) {
    return StreamBuilder<UserEntity?>(
      stream: widget.authRepository.authStateChanges,
      builder: (context, snapshot){
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }

        // If user is logged in
        if (snapshot.hasData) {
          return  Container(
            child: Text('hello world'),
          );
        }

        // If user is NOT logged in
        return LoginPage(authRepository: widget.authRepository);
      });
  }
}