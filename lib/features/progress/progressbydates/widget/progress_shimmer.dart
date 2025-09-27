import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ShimmerCardPlaceholder extends StatefulWidget {
  const ShimmerCardPlaceholder({super.key});

  @override
  State<ShimmerCardPlaceholder> createState() => _ShimmerCardPlaceholderState();
}

class _ShimmerCardPlaceholderState extends State<ShimmerCardPlaceholder>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 1200),
      vsync: this,
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 12.w,
      runSpacing: 12.h,
      children: List.generate(4, (index) => 
        AnimatedBuilder(
          animation: _controller,
          builder: (context, child) => Container(
            width: 163.5.w,
            height: 135.h,
            decoration: BoxDecoration(
              color: Color.lerp(
                Colors.grey.shade300,
                Colors.grey.shade100,
                _controller.value,
              ),
              borderRadius: BorderRadius.circular(16.r),
            ),
          ),
        ),
      ),
    );
  }
}