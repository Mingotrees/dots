import 'package:dots/src/features/authentication/presentation/widgets/google_signin_button.dart';
import 'package:flutter/material.dart';
import 'package:dots/src/features/authentication/authentication.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:dots/src/common_widgets/app_background.dart';
import 'package:dots/src/common_widgets/logo.dart';
import 'package:dots/src/features/authentication/presentation/widgets/divider.dart';

class SignUpPage extends StatefulWidget {
  const SignUpPage({super.key});

  @override
  State<SignUpPage> createState() => _SignUpPageState();
}

class _SignUpPageState extends State<SignUpPage> {
  final _usernameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();
  final _signUpController = SignupController();

  @override
  void dispose() {
    _usernameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  void _signup() {
    final error = _signUpController.validatePasswords(
      password: _passwordController.text,
      confirmPassword: _confirmPasswordController.text,
    );

    if (error != null) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(error)));
      return;
    }

    context.read<AuthBloc>().add(
      AuthSignUpRequested(
        email: _emailController.text.trim(), 
        password: _passwordController.text.trim()
      )
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: true,
      body: AppGradientBackground(
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 26, vertical: 0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: const [
                    Logo(height: 70, width: 70),
                    Text(
                      "dots.",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 44,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 40),

                UsernameField(controller: _usernameController),
                const SizedBox(height: 16),

                EmailField(),
                const SizedBox(height: 16),

                PasswordField(
                  label: "Password",
                  hint: "Enter password",
                  controller: _passwordController,
                ),
                const SizedBox(height: 16),

                PasswordField(
                  label: "Confirm Password",
                  hint: "Re-enter Password",
                  controller: _confirmPasswordController,
                ),

                const SizedBox(height: 10),

                AuthButton(text: "Sign Up", onPressed: _signup),

                const SizedBox(height: 30),

                const OrDivider(),

                const SizedBox(height: 20),

                GoogleSigninButton(
                  text: "Continue with Google",
                  icon: Image.asset("assets/icons/google_icon.png"),
                  onPressed: () {},
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
