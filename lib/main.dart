import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:dots/src/features/authentication/presentation/pages/login_page.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_database/firebase_database.dart';
import 'firebase_options.dart';
import 'package:flutter/rendering.dart';
import 'package:dots/app.dart';
import 'package:dots/src/features/authentication/data/datasources/firebase_auth_datasource.dart';
import 'package:dots/src/features/authentication/data/repositories/auth_repository_impl.dart';


void main() async{
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  FirebaseDatabase database = FirebaseDatabase.instance;
  final firebaseDatasource = FirebaseAuthDatasource();
  final authRepository = AuthRepositoryImpl(firebaseDatasource);

  debugPaintSizeEnabled = false;
  runApp(MyApp(authRepository: authRepository));
}