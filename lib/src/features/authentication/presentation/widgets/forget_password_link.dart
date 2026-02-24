import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class ForgetPasswordLink extends StatelessWidget {

const ForgetPasswordLink({ super.key });

  @override
  Widget build(BuildContext context){
    return InkWell(
      onTap: () {
        context.push('/signup');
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
    );
  }
}