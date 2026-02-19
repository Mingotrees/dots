import 'package:flutter/material.dart';

class PasswordField extends StatefulWidget {
  const PasswordField({ Key? key }) : super(key: key);

  @override
  State<PasswordField> createState() => _PasswordFieldState();
    
  }

class _PasswordFieldState extends State<PasswordField> {
  bool _obscure = true;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.fromLTRB(30,0,30,0),
      color: Colors.transparent,
      width: double.infinity,
      height: 100,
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