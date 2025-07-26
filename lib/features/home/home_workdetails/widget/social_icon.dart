import 'package:flutter/material.dart';
import 'package:michaelcurranmc/core/utils/constants/icon_path.dart';

class SocialIcon extends StatefulWidget {
  final String iconPath;
  final String label;
  final VoidCallback? onTap; // 👈 Add this

  const SocialIcon({
    super.key,
    required this.iconPath,
    required this.label,
    this.onTap, // 👈 Add this
  });

  @override
  State<SocialIcon> createState() => _SocialIconState();
}

class _SocialIconState extends State<SocialIcon> {
  bool isLiked = false;

  void _handleTap() {
    if (widget.iconPath == IconPath.react) {
      setState(() {
        isLiked = !isLiked;
      });
    }

    // Call external tap handler for other icons
    if (widget.iconPath != IconPath.react && widget.onTap != null) {
      widget.onTap!();
    }
  }

  @override
  Widget build(BuildContext context) {
    final String displayIcon = (widget.iconPath == IconPath.react && isLiked)
        ? IconPath.afterlike
        : widget.iconPath;

    return GestureDetector(
      onTap: _handleTap,
      child: Row(
        children: [
          Image.asset(
            displayIcon,
            width: 24,
            height: 24,
          ),
          const SizedBox(width: 6),
          Text(
            widget.label,
            style: const TextStyle(
              fontFamily: 'Manrope',
              fontSize: 12,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}
