import 'package:flutter/material.dart';
import 'package:michaelcurranmc/core/utils/constants/icon_path.dart';

class VideoSocialIcon extends StatelessWidget {
  final String iconPath;
  final String label;
  final VoidCallback? onTap;
  final bool isLiked;

  const VideoSocialIcon({
    super.key,
    required this.iconPath,
    required this.label,
    this.onTap,
    this.isLiked = false,
  });

  @override
  Widget build(BuildContext context) {
    final String displayIcon = (iconPath == IconPath.react && isLiked)
        ? IconPath.afterlike
        : iconPath;

    return GestureDetector(
      onTap: onTap,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Image.asset(
            displayIcon,
            width: 24,
            height: 24,
            color: isLiked ? Colors.red : null, // Highlight liked state
          ),
          const SizedBox(width: 6),
          Text(
            label,
            style: const TextStyle(
              fontFamily: 'Manrope',
              fontSize: 12,
              fontWeight: FontWeight.w500,
              color: Colors.black87,
            ),
          ),
        ],
      ),
    );
  }
}
