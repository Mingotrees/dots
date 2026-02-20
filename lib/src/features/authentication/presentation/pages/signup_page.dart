import 'package:flutter/material.dart';
import 'package:dots/src/common_widgets/app_background.dart';
import 'package:dots/src/common_widgets/logo.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:dots/src/features/authentication/presentation/widgets/email_field.dart';
import 'package:dots/src/features/authentication/presentation/widgets/password_field.dart';
import 'package:dots/src/features/authentication/presentation/widgets/username_field.dart';
import 'package:dots/src/features/authentication/presentation/widgets/auth_button.dart';
import 'package:dots/src/features/authentication/presentation/controllers/signup_controller.dart';

class SignupPage extends StatefulWidget {
  const SignupPage({super.key});

  @override
  State<SignupPage> createState() => _SignupPageState();
}

final _usernameController = TextEditingController();
final _emailController = TextEditingController();
final _passwordController = TextEditingController();
final _confirmPasswordController = TextEditingController();
final _signupController = SignupController();

class _SignupPageState extends State<SignupPage> {
  @override
  void dispose() {
    _usernameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  void _signup() {
    final error = _signupController.validatePasswords(
      password: _passwordController.text,
      confirmPassword: _confirmPasswordController.text,
    );

    if (error != null) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(error)));
      return;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: true,
      body: AppGradientBackground(
        child: SafeArea(
          child: LayoutBuilder(
            builder: (context, constraints) {
              return SingleChildScrollView(
                physics: const ClampingScrollPhysics(),
                padding: const EdgeInsets.symmetric(
                  horizontal: 26,
                  vertical: 18,
                ),
                child: ConstrainedBox(
                  constraints: BoxConstraints(minHeight: constraints.maxHeight),
                  child: IntrinsicHeight(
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
                        const SizedBox(height: 60),
                        const UsernameField(),
                        const EmailField(),
                        PasswordField(
                          label: "Password",
                          hint: "Enter password",
                          controller: _passwordController,
                        ),
                        PasswordField(
                          label: "Confirm Password",
                          hint: "Re-enter Password",
                          controller: _confirmPasswordController,
                        ),
                        AuthButton(text: "Sign Up", onPressed: _signup),
                      ],
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
