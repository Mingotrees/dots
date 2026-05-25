import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:dots/src/common_widgets/common_widgets.dart';
import 'package:dots/src/common_widgets/showErrorSnackbar.dart';
import 'package:dots/src/features/authentication/authentication.dart';

class ForgotPasswordPage extends StatefulWidget {
  const ForgotPasswordPage({super.key});
  @override
  State<ForgotPasswordPage> createState() => _ForgotPasswordPageState();
}

class _ForgotPasswordPageState extends State<ForgotPasswordPage> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  @override
  void dispose() {
    _emailController.dispose();
    super.dispose();
  }

  void _submit() {
    if (_formKey.currentState?.validate() != true) return;
    context.read<AuthBloc>().add(
      AuthPasswordResetRequested(email: _emailController.text.trim()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<AuthBloc, AuthState>(
      listener: (context, state) {
        if (state is AuthError) {
          showErrorSnackbar(context, state.message);
        }
        if (state is AuthPasswordResetEmailSent) {
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text(state.message)));
        }
      },
      child: Scaffold(
        body: AppGradientBackground(
          backgroundType: 3,
          child: SafeArea(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(30, 0, 30, 0),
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
                    AuthButton(
                      onPressed: _submit,
                      buttonColor: 0xFF5381B2,
                      text: 'SEND RESET LINK',
                      opacity: 0.34,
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
