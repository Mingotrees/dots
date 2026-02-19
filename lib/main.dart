import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_database/firebase_database.dart';
import 'firebase_options.dart';
import 'src/features/onboarding/onboarding_logo.dart';
import 'src/features/onboarding/onboarding_rome.dart';


void main() async{
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  FirebaseDatabase database = FirebaseDatabase.instance;

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      home: OnboardingRome(), 
      debugShowCheckedModeBanner: false,
    );
  }
}

class LoginScreen extends StatelessWidget {
const LoginScreen({ Key? key }) : super(key: key);

  @override
  Widget build(BuildContext context){
    return Scaffold(
      backgroundColor: Colors.transparent,
      extendBodyBehindAppBar: true,
      body: Container(
        // 2. Add BoxDecoration with LinearGradient
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            // 3. Define the start and end points for the gradient direction
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            // 4. Define the colors for the gradient
            colors: [
              Colors.blue,
              Colors.purple,
            ],
          ),
        ),
        // 5. Add your screen content here
        child: const Column(
          children: [
            CustomHeader(),
          ],
        ),
      ),
    );
  }
}


// WIDGETS FOR LOGIN SCREEN
class CustomHeader extends StatelessWidget {
  const CustomHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
    );
  }
}
