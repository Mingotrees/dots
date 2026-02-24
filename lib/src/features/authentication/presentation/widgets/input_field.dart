import 'package:flutter/material.dart';

class InputField extends StatelessWidget{
  final TextEditingController controller;
  final String label;
  final String hint;

  const InputField({
    super.key,
    required this.controller,
    required this.label,
    required this.hint,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.transparent,
      width: double.infinity,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: TextStyle(
              fontSize: 12.0,
              color: Colors.white
            ),
          ),
          TextField(
            controller: controller,
            style: TextStyle(
              color: Colors.white
            ),

            decoration: InputDecoration(
              border: UnderlineInputBorder(),
              hintText: hint,
              hintStyle: TextStyle(fontSize: 12),
            ),
          )
        ],
      )
    );
  }

}
