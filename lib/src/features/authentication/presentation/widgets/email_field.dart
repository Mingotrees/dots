import 'package:flutter/material.dart';

class EmailField extends StatelessWidget {
  final TextEditingController controller;
  const EmailField({super.key, required this.controller});

  @override
  Widget build(BuildContext context){
    return Container(
      color: Colors.transparent,
      width: double.infinity,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Email/Username', 
            style: TextStyle(
              fontSize: 12.0,
              color: Colors.white
            ),
          ),

          TextField(
            controller: controller,
            style: TextStyle(
              color: Colors.white,
            ),
            decoration: InputDecoration(
              border: UnderlineInputBorder(),
              hintText: 'user@gmail.com',
              hintStyle: TextStyle(
                fontSize: 13
              )
            ),
          )
        ],
      )
    );
  }
}