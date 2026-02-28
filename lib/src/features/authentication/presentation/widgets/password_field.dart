import 'package:flutter/material.dart';

enum PasswordStrength { weak, moderate, strong }

PasswordStrength getPasswordStrength(String password) {
  if (password.isEmpty) return PasswordStrength.weak;

  final hasLower = RegExp(r'[a-z]').hasMatch(password);
  final hasUpper = RegExp(r'[A-Z]').hasMatch(password);
  final hasDigit = RegExp(r'\d').hasMatch(password);
  final hasSpecial = RegExp(
    r'[!@#$%^&*(),.?":{}|<>_\-\\/\[\]=+;`~]',
  ).hasMatch(password);

  final score = [
    hasLower,
    hasUpper,
    hasDigit,
    hasSpecial,
  ].where((e) => e).length;

  if (password.length >= 10 && score >= 3) {
    return PasswordStrength.strong;
  } else if (password.length >= 8 && score >= 2) {
    return PasswordStrength.moderate;
  } else {
    return PasswordStrength.weak;
  }
}

String strengthLabel(PasswordStrength strength) {
  switch (strength) {
    case PasswordStrength.weak:
      return "Weak";
    case PasswordStrength.moderate:
      return "Moderate";
    case PasswordStrength.strong:
      return "Strong";
  }
}

Color strengthColor(PasswordStrength strength) {
  switch (strength) {
    case PasswordStrength.weak:
      return Colors.redAccent;
    case PasswordStrength.moderate:
      return Colors.amber;
    case PasswordStrength.strong:
      return Colors.greenAccent;
  }
}

class PasswordField extends StatefulWidget {
  final TextEditingController controller;
  final String label;
  final String hintText;
  final bool showStrength;

  const PasswordField({
    super.key,
    required this.controller,
    required this.label,
    required this.hintText,
    this.showStrength = false,
  });

  @override
  State<PasswordField> createState() => _PasswordFieldState();
}

class _PasswordFieldState extends State<PasswordField> {
  bool _obscure = true;

  @override
  Widget build(BuildContext context) {
    final text = widget.controller.text;
    final shouldShowStrength = widget.showStrength && text.isNotEmpty;

    final strength = getPasswordStrength(text);
    final color = strengthColor(strength);

    return Container(
      width: double.infinity,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            widget.label,
            style: const TextStyle(fontSize: 12.0, color: Colors.white),
          ),

          TextField(
            controller: widget.controller,
            style: const TextStyle(color: Colors.white),
            obscureText: _obscure,
            onChanged: (_) {
              if (widget.showStrength) setState(() {});
            },
            decoration: InputDecoration(
              hintText: widget.hintText,
              hintStyle: TextStyle(
                fontSize: 13,
                color: Colors.white.withOpacity(0.4),
              ),

              enabledBorder: UnderlineInputBorder(
                borderSide: BorderSide(
                  color: shouldShowStrength
                      ? color
                      : Colors.white.withOpacity(0.6),
                ),
              ),

              focusedBorder: UnderlineInputBorder(
                borderSide: BorderSide(
                  color: shouldShowStrength ? color : Colors.white,
                  width: 1.5,
                ),
              ),

              suffixIcon: IconButton(
                icon: Icon(
                  _obscure ? Icons.visibility : Icons.visibility_off,
                  color: Colors.white,
                ),
                onPressed: () {
                  setState(() {
                    _obscure = !_obscure;
                  });
                },
              ),
            ),
          ),

          if (shouldShowStrength) ...[
            const SizedBox(height: 8),
            Row(
              children: [
                Icon(Icons.error_outline, size: 16, color: color),
                const SizedBox(width: 8),
                Text(
                  "Password strength: ${strengthLabel(strength)}",
                  style: TextStyle(color: color, fontSize: 12),
                ),
              ],
            ),
          ],

          const SizedBox(height: 18),
        ],
      ),
    );
  }
}
