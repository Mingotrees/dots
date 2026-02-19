import 'package:flutter/material.dart';

class EmailField extends StatelessWidget {
  const EmailField({ Key? key }) : super(key: key);
  @override
  Widget build(BuildContext context){
    return Container(
      padding: EdgeInsets.fromLTRB(30, 0, 30, 0),
      color: Colors.transparent,
      width: double.infinity,
      height: 100,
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