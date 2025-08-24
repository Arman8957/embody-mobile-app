import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart'; // Import ScreenUtil

class RecentMilestones extends StatelessWidget {
  const RecentMilestones({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "Recent Milestone",
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 16.sp,
          ), // Responsive font size
        ),
        SizedBox(height: 8.h), // Responsive vertical spacing
        Container(
          width: 343.w, // Responsive width
          height: 48.h, // Responsive height
          margin: EdgeInsets.only(bottom: 8.h), // Responsive vertical margin
          decoration: BoxDecoration(
            color: const Color(0xFFF6FCF8),
            borderRadius: BorderRadius.circular(
              8.r,
            ), // Responsive border radius
            border: Border.all(
              color: const Color(0xFFA4E0B3),
              width: 1.w, // Responsive border width
            ),
          ),
          child: Row(
            children: [
              SizedBox(width: 12.w), // Responsive horizontal spacing
              const Icon(Icons.star, color: Color(0xFF1C552A)),
              SizedBox(width: 12.w), // Responsive horizontal spacing
              const Expanded(
                child: Text(
                  "New PR! Deadlift: 110 KG. Keep it up!",
                  style: TextStyle(
                    color: Color(0xFF1C552A),
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),
        ),
        Container(
          width: 343.w, // Responsive width
          height: 48.h, // Responsive height
          decoration: BoxDecoration(
            color: const Color(0xFFEFF8FF),
            borderRadius: BorderRadius.circular(
              8.r,
            ), // Responsive border radius
            border: Border.all(
              color: const Color(0xFF84CAFF),
              width: 1.w, // Responsive border width
            ),
          ),
          child: Row(
            children: [
              SizedBox(width: 12.w), // Responsive horizontal spacing
              const Icon(Icons.emoji_events, color: Color(0xFF1849A9)),
              SizedBox(width: 12.w), // Responsive horizontal spacing
              const Expanded(
                child: Text(
                  "Streak! 10 Workout Streak Achieved!",
                  style: TextStyle(
                    color: Color(0xFF1849A9),
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
