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
      child: ElevatedButton(
        onPressed: isLoading ? null : onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xFF5381B2).withValues(alpha: 0.34),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15),
          ),
        ),
        child: isLoading 
          ? const CircularProgressIndicator() 
          : const Text(
              "SIGN IN",
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
      ),
    );
  }
}