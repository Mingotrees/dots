import 'package:flutter/material.dart';


class LoginButton extends StatelessWidget {
  final VoidCallback onPressed;
  final bool isLoading;

const LoginButton({ 
  super.key,
   required this.onPressed,
   this.isLoading = false,
  });

  @override
  Widget build(BuildContext context){
    return Container(
      margin: EdgeInsets.only(top: 10),
      width: double.infinity,
      height: 40,
      decoration: BoxDecoration(
        color: const Color(0xFF5381B2).withValues(alpha: 0.34),
        borderRadius: BorderRadiusGeometry.all(Radius.circular(15))
      ),
      child: Center(
        child: isLoading ? const CircularProgressIndicator() : 
        Text(
          "SIGN IN",
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.white
          ),
        ),
      ),
    );
  }
}



