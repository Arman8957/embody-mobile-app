import 'package:flutter/material.dart';

class UsernameVerifiedRow extends StatelessWidget {
  final String username;
  const UsernameVerifiedRow({super.key, required this.username});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(
          username,
          style: const TextStyle(
            fontFamily: 'Manrope',
            fontWeight: FontWeight.w600,
            fontSize: 16,
            color: Colors.white,
          ),
        ),
        const SizedBox(width: 4),
        const Icon(Icons.verified, color: Colors.blueAccent, size: 16),
      ],
    );
  }
}