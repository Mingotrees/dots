import 'package:flutter/material.dart';

class PasswordField extends StatefulWidget {
  final TextEditingController controller;
  final String label;
  final String hintText;

  const PasswordField({ 
    super.key,
    required this.controller,
    required this.label,
    required this.hintText
    });

  @override
  State<PasswordField> createState() => _PasswordFieldState();
}

class _PasswordFieldState extends State<PasswordField> {
  bool _obscure = true;

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.transparent,
      width: double.infinity,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            widget.label,
            style: TextStyle(fontSize: 12.0, color: Colors.white),
          ),

          TextField(
            controller: widget.controller,
            style: TextStyle(
              color: Colors.white,
            ),

            obscureText: _obscure,
            decoration: InputDecoration(
              border: UnderlineInputBorder(),
              hintText: widget.hintText,
              hintStyle: TextStyle(fontSize: 13),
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
        ],
      ),
    );
  }
}

