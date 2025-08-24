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
          child: StatCard(
            // Use Image.asset to load the local image file
            icon: Image.asset('assets/icons/firered.png'),
            value: "250",
            label: "Workouts",
            color: Colors.redAccent,
          ),
        ),
        SizedBox(
          width: 163.5.w, // Responsive width
          height: 135.h, // Responsive height
          child: StatCard(
            // Use Image.asset to load the local image file
            icon: Image.asset('assets/icons/firegreen.png'),
            value: "12 Days",
            label: "Streak",
            color: Colors.greenAccent,
          ),
        ),
        SizedBox(
          width: 163.5.w, // Responsive width
          height: 135.h, // Responsive height
          child: StatCard(
            // Use Image.asset to load the local image file
            icon: Image.asset('assets/icons/armgym.png'),
            value: "120 KG",
            label: "Volume",
            color: Colors.blueAccent,
          ),
        ),
        SizedBox(
          width: 163.5.w, // Responsive width
          height: 135.h, // Responsive height
          child: StatCard(
            // Use Image.asset to load the local image file
            icon: Image.asset('assets/icons/running.png'),
            value: "55 KM",
            label: "Distance",
            color: Colors.orangeAccent,
          ),
        ),
      ],
    );
  }
}
