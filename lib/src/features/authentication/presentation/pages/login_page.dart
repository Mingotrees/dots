import 'package:flutter/material.dart';
import 'package:dots/src/common_widgets/app_background.dart';
import 'package:dots/src/features/authentication/presentation/widgets/email_field.dart';
import 'package:dots/src/features/authentication/presentation/widgets/password_field.dart';


class LoginScreen extends StatelessWidget {
  const LoginScreen({ Key? key }) : super(key: key);

  @override
  Widget build(BuildContext context){
    return Scaffold(
      body: AppGradientBackground(
        child: SafeArea(
          child: Column(
            children: [
              EmailField(),
              PasswordField(),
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
            ]
          ),
        ),
      ),
    );
  }
}