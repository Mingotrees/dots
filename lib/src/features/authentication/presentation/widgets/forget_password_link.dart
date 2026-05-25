import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

class ForgetPasswordLink extends StatelessWidget {

const ForgetPasswordLink({ super.key });

  @override
  Widget build(BuildContext context){
    return InkWell(
      onTap: () {
        context.push('/signup');
      },
      child: Text(
        "Forgot Password?",
        style: GoogleFonts.inter(
          decorationColor: Colors.white.withAlpha(0),
          fontSize: 12,
          color: Colors.white
        ),
      ),
    );
  }
}