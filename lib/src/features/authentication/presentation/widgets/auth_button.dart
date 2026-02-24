import 'package:flutter/material.dart';


class AuthButton extends StatelessWidget {
  final VoidCallback onPressed;
  final String text;
  final bool isLoading;
  final int buttonColor;
  final double opacity;
  final Color textColor;

const AuthButton({ 
    super.key,
    required this.onPressed,
    required this.buttonColor,
    required this.text, 
    required this.opacity,
    this.textColor = Colors.white,
    this.isLoading = false,
     });

  @override
  Widget build(BuildContext context){
    return Container(
      margin: EdgeInsets.fromLTRB(0,10,0,10),
      width: double.infinity,
      height: 40,
      child: ElevatedButton(
        onPressed: isLoading ? null : onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: Color(buttonColor).withValues(alpha: opacity),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15),
          ),
        ),
        child: isLoading 
          ? const CircularProgressIndicator() 
          : Text(
              text,
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: textColor,
              ),
            ),
      ),
    );
  }
}