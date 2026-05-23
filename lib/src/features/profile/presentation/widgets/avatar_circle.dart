import 'package:flutter/material.dart';

class AvatarCircle extends StatelessWidget {
  final String? avatarUrl;
  final double size;

  const AvatarCircle({super.key, required this.avatarUrl, required this.size});

  @override
  Widget build(BuildContext context) {
    final hasAvatar = avatarUrl != null && avatarUrl!.trim().isNotEmpty;

    return Container(
      height: size,
      width: size,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(size / 2),
        image: hasAvatar
            ? DecorationImage(
                image: NetworkImage(avatarUrl!),
                fit: BoxFit.cover,
              )
            : null,
      ),
      child: hasAvatar
          ? null
          : Icon(
              Icons.person,
              color: const Color.fromRGBO(0, 15, 34, 1),
              size: size * 0.45,
            ),
    );
  }
}
