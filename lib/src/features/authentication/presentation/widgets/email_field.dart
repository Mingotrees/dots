import 'package:flutter/material.dart';

class EmailField extends StatelessWidget {
  final TextEditingController controller;

  const EmailField({
     Key? key,
     required this.controller,
     }) : super(key: key);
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