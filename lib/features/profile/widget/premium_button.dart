import 'package:flutter/material.dart';
import 'package:michaelcurranmc/core/common/styles/global_text_style.dart';

class PremiumButton extends StatelessWidget {
  final VoidCallback? onTap;
  const PremiumButton({
    this.onTap,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        alignment: Alignment.center,
        height: 24,
        width: 67,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              const Color(0xffE04F16),
              const Color(0xffF38744),
              const Color(0xffE04F16),
            ],
          ),
          borderRadius: BorderRadius.circular(4.0),
        ),
        // padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 12),
        child: FittedBox(
          child: Text(
            'Premium',
            style: getTextStyle(
              color: Colors.white,
              fontSize: 12,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      ),
    );
  }
}