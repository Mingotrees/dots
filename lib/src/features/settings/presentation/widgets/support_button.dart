import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:google_fonts/google_fonts.dart';

class SupportButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;

  const SupportButton({
    super.key,
    required this.icon,
    required this.label,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(14),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 14),
        decoration: BoxDecoration(
          color: const Color(0xFF0A1B33),
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: const Color(0xFF12274A)),
        ),
        child: Column(
          children: [
            Icon(icon, color: Colors.white70),
            const Gap(8),
            Text(
              label,
              style: GoogleFonts.inter(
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
