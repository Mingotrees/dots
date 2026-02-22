import 'package:dots/src/features/authentication/presentation/bloc/auth_bloc.dart';
import 'package:dots/src/features/authentication/presentation/bloc/auth_event.dart';
import 'package:flutter/material.dart';
import 'package:dots/src/features/authentication/presentation/controllers/signup_controller.dart';
import 'package:dots/src/features/authentication/presentation/widgets/widgets.dart';
import 'package:dots/src/common_widgets/common_widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SignupPage extends StatefulWidget {
  const SignupPage({super.key});
  @override
  State<SignupPage> createState() => _SignupPageState();
}

class _SignupPageState extends State<SignupPage> {
  final _usernameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();
  final _signupController = SignupController();

  @override
  void dispose() {
    _usernameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  // void _signIn(){
  //   context.read<AuthBloc>().add(
  //     AuthSignInRequested(
  //       email: _emailController.text.trim(), 
  //       password: _passwordController.text.trim(),
  //       ),
  //   );
  // }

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
                        EmailField(
                          controller: _emailController
                        ),
                        PasswordField(
                          controller: _passwordController,
                        ),
                        PasswordField(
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
