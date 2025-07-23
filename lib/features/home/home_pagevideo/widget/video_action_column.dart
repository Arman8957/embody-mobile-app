import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';

class VideoActionColumn extends StatelessWidget {
  final String avatar;
  final String likes;
  final String comments;
  final String shares;

  const VideoActionColumn({
    super.key,
    required this.avatar,
    required this.likes,
    required this.comments,
    required this.shares,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        CircleAvatar(
          backgroundImage: AssetImage(avatar),
          radius: 26,
        ),
        const SizedBox(height: 24),
        _ActionIcon(icon: Iconsax.heart, label: likes),
        const SizedBox(height: 20),
        _ActionIcon(icon: Iconsax.message, label: comments),
        const SizedBox(height: 20),
        _ActionIcon(icon: Iconsax.send_2, label: shares),
      ],
    );
  }
}

class _ActionIcon extends StatelessWidget {
  final IconData icon;
  final String label;

  const _ActionIcon({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Icon(icon, color: Colors.white, size: 28),
        const SizedBox(height: 6),
        Text(
          label,
          style: const TextStyle(
            fontFamily: 'Manrope',
            color: Colors.white,
            fontSize: 12,
          ),
        ),
      ],
    );
  }
}