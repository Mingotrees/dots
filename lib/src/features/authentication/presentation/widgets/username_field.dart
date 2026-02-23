import 'package:flutter/material.dart';

class UsernameField extends StatelessWidget {
  final TextEditingController? controller;

  const UsernameField({super.key, this.controller});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 100,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Username',
            style: TextStyle(fontSize: 12.0, color: Colors.white),
          ),

          const SizedBox(height: 8),

          TextField(
            controller: controller,
            style: const TextStyle(color: Colors.white),
            decoration: const InputDecoration(
              border: UnderlineInputBorder(),
              hintText: 'Enter username',
              hintStyle: TextStyle(fontSize: 13),
            ),
          ),
        ],
      ),
    );
  }
}
