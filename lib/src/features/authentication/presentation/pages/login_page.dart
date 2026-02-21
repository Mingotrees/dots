import 'package:flutter/material.dart';
import '../../data/datasources/firebase_auth_datasource.dart';
import '../../data/repositories/auth_repository_impl.dart';
import '../../domain/entities/user.dart';
import '../../domain/repositories/auth_repository.dart';
import 'package:dots/src/common_widgets/app_background.dart';
import 'package:dots/src/features/authentication/presentation/widgets/email_field.dart';
import 'package:dots/src/features/authentication/presentation/widgets/password_field.dart';
import 'package:dots/src/features/authentication/presentation/widgets/login_button.dart';


class LoginPage extends StatefulWidget {
  final AuthRepository authRepository;
 
  const LoginPage({
     Key? key,
     required this.authRepository, 
     }) : super(key: key);

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  

  @override
  void dispose(){
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  void _login(){
    final email = emailController.text;
    final password = passwordController.text;
  }


  @override
  Widget build(BuildContext context){
    return Scaffold(
      body: AppGradientBackground(
        child: SafeArea(
          child: Container(
              padding: EdgeInsets.fromLTRB(30,0,30,0),
              child: Column(
                spacing: 20,
              children: [
                EmailField(controller: emailController,),
                PasswordField(controller: passwordController,),
                InkWell(
                  onTap: () {
                    // Action to perform when the text is clicked
                    print('Text Clicked!');
                  },
                  child: RichText(
                    text: TextSpan(
                      style: TextStyle(
                        decoration: TextDecoration.underline,
                        decorationColor: Colors.white,
                        fontSize: 12,
                        color: Colors.white
                      ),
                      children: [
                        TextSpan(text: "Forget "),
                        TextSpan(
                          style: TextStyle(fontWeight: FontWeight.bold),
                          text: "Username "),
                        TextSpan(text: "or "),
                        TextSpan(
                          style: TextStyle(fontWeight: FontWeight.bold),
                          text: "Password "
                          ),
                      ]
                    ),
                  ),
                ),
                LoginButton(onPressed: _login),
              ]
            ),
          ),
        ),
      ),
    );
  }
}