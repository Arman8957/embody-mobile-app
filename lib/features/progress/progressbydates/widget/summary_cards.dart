import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart'; // Import ScreenUtil
import 'stat_card.dart';

class SummaryCards extends StatelessWidget {
  const SummaryCards({super.key});

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 12.w, // Responsive horizontal spacing
      runSpacing: 12.h, // Responsive vertical spacing between "runs" or rows
      children: [
        SizedBox(
          width: 163.5.w, // Responsive width
          height: 135.h, // Responsive height
          child: const StatCard(
            emoji: "🏋️‍♂️",
            value: "250",
            label: "Workouts",
            color: Colors.redAccent,
          ),
        ),
        SizedBox(
          width: 163.5.w, // Responsive width
          height: 135.h, // Responsive height
          child: const StatCard(
            emoji: "🔥",
            value: "12 Days",
            label: "Streak",
            color: Colors.greenAccent,
          ),
        ),
        SizedBox(
          width: 163.5.w, // Responsive width
          height: 135.h, // Responsive height
          child: const StatCard(
            emoji: "📦",
            value: "120 KG",
            label: "Volume",
            color: Colors.blueAccent,
          ),
        ),
        SizedBox(
          width: 163.5.w, // Responsive width
          height: 135.h, // Responsive height
          child: const StatCard(
            emoji: "📍",
            value: "55 KM",
            label: "Distance",
            color: Colors.orangeAccent,
          ),
        ),
      ],
    );
  }
}
