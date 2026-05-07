import 'package:dots/src/common_widgets/showErrorSnackbar.dart';
import 'package:flutter/material.dart';
import 'package:dots/src/features/authentication/authentication.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:dots/src/common_widgets/common_widgets.dart';

class SignUpPage extends StatefulWidget {
  const SignUpPage({super.key});

  @override
  State<SignUpPage> createState() => _SignUpPageState();
}

class _SignUpPageState extends State<SignUpPage> {
  final _formKey = GlobalKey<FormState>(); 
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

  void _signInWithGoogle(){
    context.read<AuthBloc>().add(
      AuthGoogleSignInRequested(),
    );
  }

  void _signup() {
    if (_formKey.currentState?.validate() != true) return; // add this first

    final error = _signUpController.validatePasswords(
      password: _passwordController.text.trim(),
      confirmPassword: _confirmPasswordController.text.trim(),
    );

    if (error != null) {
      showErrorSnackbar(context, error);
      return;
    }

    context.read<AuthBloc>().add(
      AuthSignUpRequested(
        email: _emailController.text.trim(),
        password: _passwordController.text.trim(),
        username: _usernameController.text.trim(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<AuthBloc, AuthState>(
      listener: (context, state) {
         if (state is AuthError) {
          showErrorSnackbar(context, state.message);
          return;
        }
      },
      child: Scaffold(
        resizeToAvoidBottomInset: true,
        body: AppGradientBackground(
          backgroundType: 3,
          child: SafeArea(
            child: SingleChildScrollView(
              padding: EdgeInsets.fromLTRB(30, 0, 30, 0),
              child: Form(
                key: _formKey,
                child: Column(
                  spacing: 20,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Header(topPadding: 35, bottomPadding: 35),
                    InputField(
                      controller: _usernameController,
                      label: 'Username',
                      hint: 'John Doe',
                    ),
                    InputField(
                      controller: _emailController,
                      label: 'Email',
                      hint: 'user@gmail.com',
                    ),
                    PasswordField(
                      controller: _passwordController,
                      label: 'Password',
                      hintText: 'enter your password',
                      showStrength: true,
                    ),
                    PasswordField(
                      controller: _confirmPasswordController,
                      label: 'Confirm Password',
                      hintText: 'enter password again',
                      showStrength: false,
                    ),
                    AuthButton(
                      text: "SIGN UP",
                      onPressed: _signup,
                      buttonColor: 0xFFFFFFFF,
                      opacity: 100,
                      textColor: Colors.black,
                    ),
                    const OrDivider(),
                    Column(
                      spacing: 5,
                      children: [
                        CustomSigninButton(
                          image: 'assets/icons/google_icon.svg',
                          label: 'Continue with Google',
                          onPressed: () {
                            _signInWithGoogle();
                          },
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
