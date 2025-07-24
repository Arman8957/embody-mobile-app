// lib/features/home/home_workdetails/widget/social_icon.dart

import 'package:flutter/material.dart';

class SocialIcon extends StatelessWidget {
  final String iconPath;
  final String label;

  const SocialIcon({required this.iconPath, required this.label, super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Image.asset(iconPath, width: 24, height: 24),
        const SizedBox(width: 6),
        Text(
          label,
          style: const TextStyle(fontFamily: 'Manrope'),
        ),
      ],
    );
  }
}
