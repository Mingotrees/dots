import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

class ForgotPasswordLink extends StatelessWidget {
  const ForgotPasswordLink({super.key});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        context.push('/forgot-password');
      },
      child: Text(
        "Forgot Password?",
        style: GoogleFonts.inter(
          decorationColor: Colors.white.withAlpha(0),
          fontSize: 12,
          color: Colors.white,
        ),
      ),
    );
  }
}
