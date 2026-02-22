import 'package:flutter/material.dart';

class PasswordField extends StatefulWidget {
  final TextEditingController controller;

  const PasswordField({ 
    Key? key,
    required this.controller,
    }) : super(key: key);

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
            'Password', 
            style: TextStyle(
              fontSize: 12.0,
              color: Colors.white
            ),
          ),

          TextField(
            controller: widget.controller,
            style: TextStyle(
              color: Colors.white,
            ),
            obscureText: _obscure,
            decoration: InputDecoration(
              border: UnderlineInputBorder(),
              hintText: 'Enter Password',
              hintStyle: TextStyle(
                fontSize: 13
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
          )
        ],
      )
    );
  }
}