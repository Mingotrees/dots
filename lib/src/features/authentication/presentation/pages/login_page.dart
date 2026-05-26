import 'package:dots/src/common_widgets/showErrorSnackbar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:dots/src/common_widgets/common_widgets.dart';
import 'package:dots/src/features/authentication/authentication.dart';
import 'package:go_router/go_router.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});
  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _signIn() {
    if (_formKey.currentState?.validate() != true) return;
    context.read<AuthBloc>().add(
      AuthSignInRequested(
        email: _emailController.text.trim(),
        password: _passwordController.text.trim(),
      ),
    );
  }

  void _signInWithGoogle() {
    context.read<AuthBloc>().add(AuthGoogleSignInRequested());
  }

  void _signInWithFacebook() {
    context.read<AuthBloc>().add(AuthFacebookSignInRequested());
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<AuthBloc, AuthState>(
      listener: (context, state) {
        if (state is AuthError) {
          showErrorSnackbar(context, state.message);
        }
      },
      child: Scaffold(
        body: AppGradientBackground(
          backgroundType: 3,
          child: SafeArea(
            child: BlocBuilder<AuthBloc, AuthState>(
              builder: (context, state) {
                final isLoading = state is AuthLoading;
                return Container(
                  padding: EdgeInsets.fromLTRB(30, 0, 30, 0),
                  child: Form(
                    key: _formKey,
                    child: Column(
                      spacing: 20,
                      children: [
                        Header(topPadding: 35, bottomPadding: 35),
                        InputField(
                          controller: _emailController,
                          label: 'Email',
                          hint: 'user@gmail.com',
                        ),
                        PasswordField(
                          controller: _passwordController,
                          label: 'Password',
                          hintText: 'enter your password',
                        ),
                        ForgotPasswordLink(),
                        AuthButton(
                          onPressed: _signIn,
                          buttonColor: 0xFF5381B2,
                          text: "SIGN IN",
                          opacity: 0.34,
                          isLoading: isLoading,
                        ),
                        OrDivider(),
                        Column(
                          spacing: 5,
                          children: [
                            if (!isLoading)
                              CustomSigninButton(
                                image: 'assets/icons/google_icon.svg',
                                label: 'Continue with Google',
                                onPressed: () {
                                  _signInWithGoogle();
                                },
                              ),
                          ],
                        ),
                        Container(
                          margin: EdgeInsets.only(top: 50),
                          child: Column(
                            children: [
                              Text(
                                'Don'
                                't Have An Account Yet?',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 12,
                                ),
                              ),
                              AuthButton(
                                onPressed: () {
                                  context.push('/signup');
                                },
                                buttonColor: 0xFFFFFF,
                                text: 'SIGN UP',
                                opacity: 1.0,
                                textColor: Colors.black,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}

