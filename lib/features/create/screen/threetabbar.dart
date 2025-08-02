import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class CreateNewTabBar extends StatelessWidget {
  const CreateNewTabBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 132,
      height: 148,
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: Colors.black,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Create New',
            style: GoogleFonts.manrope(
              color: Colors.grey,
              fontSize: 12,
            ),
          ),
          const SizedBox(height: 8),
          const _TabButton(icon: Icons.fitness_center, label: 'Workout'),
          const SizedBox(height: 4),
          const _TabButton(icon: Icons.edit, label: 'Post'),
          const SizedBox(height: 4),
          const _TabButton(icon: Icons.videocam, label: 'Live'),
        ],
      ),
    );
  }
}

class _TabButton extends StatelessWidget {
  final IconData icon;
  final String label;

  const _TabButton({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 132,
      height: 44,
      padding: const EdgeInsets.symmetric(horizontal: 10),
      decoration: BoxDecoration(
        color: const Color(0xFFF3F4F6),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: const Color(0xFFD2D6DB), width: 1),
      ),
      child: Row(
        children: [
          Icon(icon, size: 18, color: const Color(0xFF4D5761)),
          const SizedBox(width: 8),
          Text(
            label,
            style: GoogleFonts.manrope(
              fontSize: 16,
              fontWeight: FontWeight.w500,
              color: const Color(0xFF4D5761),
            ),
          ),
        ],
      ),
    );
  }
}
