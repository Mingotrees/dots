import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart' as fb;
import 'package:dots/src/common_widgets/common_widgets.dart';
import 'package:dots/src/features/authentication/authentication.dart';

class ResetPasswordPage extends StatefulWidget {
  final String oobCode;
  const ResetPasswordPage({super.key, required this.oobCode});
  @override
  State<ResetPasswordPage> createState() => _ResetPasswordPageState();
}

class _ResetPasswordPageState extends State<ResetPasswordPage> {
  final _formKey = GlobalKey<FormState>();
  final _passwordController = TextEditingController();
  bool _loading = false;
  @override
  void dispose() {
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (_formKey.currentState?.validate() != true) return;
    setState(() => _loading = true);
    try {
      await fb.FirebaseAuth.instance.confirmPasswordReset(
        code: widget.oobCode,
        newPassword: _passwordController.text.trim(),
      );
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Password reset successful. Please log in.'),
        ),
      );
      Navigator.of(context).popUntil((route) => route.isFirst);
    } on fb.FirebaseAuthException catch (e) {
      final msg = e.message ?? 'Failed to reset password.';
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(msg)));
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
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
                  PasswordField(
                    controller: _passwordController,
                    label: 'New Password',
                    hintText: 'Enter your new password',
                  ),
                  AuthButton(
                    onPressed: () => _submit(),
                    buttonColor: 0xFF5381B2,
                    text: 'RESET PASSWORD',
                    opacity: 0.34,
                    isLoading: _loading,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
