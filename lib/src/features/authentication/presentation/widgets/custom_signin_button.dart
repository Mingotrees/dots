import "package:flutter/material.dart";
import "package:flutter_svg/flutter_svg.dart";

class CustomSigninButton extends StatelessWidget {
  final VoidCallback onPressed;
  final String image;
  final String label;

  const CustomSigninButton({
    super.key,
    required this.onPressed,
    required this.image,
    required this.label
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(14),
      onTap: onPressed,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 10),
        child: Row(
          spacing: 20,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SvgPicture.asset(
               width: 25,
                    height: 25,
                    image),
            Text(
              label,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 12,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
