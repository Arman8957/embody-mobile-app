import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart'; // Import ScreenUtil

class PersonalRecords extends StatelessWidget {
  const PersonalRecords({super.key});

  final List<Map<String, String>> records = const [
    {"title": "Bench Press", "value": "50 KG", "date": "Tuesday, May 27, 2025"},
    {"title": "Squat", "value": "50 KG", "date": "Tuesday, May 27, 2025"},
    {"title": "Deadlift", "value": "50 KG", "date": "Tuesday, May 27, 2025"},
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          " Personal Records",
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 16.sp, // Use .sp for responsive font size
          ),
        ),
        SizedBox(height: 8.h), // Use .h for responsive vertical spacing
        ...records.map((rec) {
          return Container(
            width: 343.w, // Use .w for responsive width
            height: 68.h, // Use .h for responsive height
            margin: EdgeInsets.only(
              bottom: 8.h,
            ), // Use .h for responsive vertical margin
            padding: EdgeInsets.symmetric(
              horizontal: 12.w,
            ), // Use .w for responsive horizontal padding
            decoration: BoxDecoration(
              color: Colors.grey[50],
              border: Border.all(color: Colors.grey[300]!),
              borderRadius: BorderRadius.circular(
                12.r,
              ), // Use .r for responsive border radius
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      rec['title']!,
                      style: TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: 14.sp,
                      ), // Responsive font size
                    ),
                    SizedBox(height: 4.h), // Responsive spacing
                    Text(
                      rec['date']!,
                      style: TextStyle(
                        fontSize: 12.sp,
                        color: Colors.grey,
                      ), // Responsive font size
                    ),
                  ],
                ),
                Row(
                  children: [
                    Text(
                      rec['value']!,
                      style: TextStyle(
                        fontSize: 16.sp, // Responsive font size
                        fontWeight: FontWeight.bold,
                        color: const Color(0xFF2CBD50),
                      ),
                    ),
                    SizedBox(width: 6.w), // Responsive spacing
                    Text(
                      "(1 rep)",
                      style: TextStyle(
                        fontSize: 12.sp, // Responsive font size
                        fontWeight: FontWeight.w500,
                        color: Colors.grey,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          );
        }).toList(), // Add .toList() to fix a potential issue with spreads
      ],
    );
  }
}
