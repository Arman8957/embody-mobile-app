import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart'; // Import ScreenUtil
import 'package:get/get.dart';
import 'package:michaelcurranmc/features/onboarding_screen_info/experience_level_screen.dart';

class GoalSelectionScreen extends StatefulWidget {
  const GoalSelectionScreen({super.key});

  @override
  State<GoalSelectionScreen> createState() => _GoalSelectionScreenState();
}

class _GoalSelectionScreenState extends State<GoalSelectionScreen> {
  final List<int> selectedIndexes = [];

  final List<Map<String, String>> goals = [
    {
      "title": "Build Muscle",
      "subtitle": "Focus on hypertrophy and increasing muscle size.",
    },
    // {
    //   "title": "Increase Strength",
    //   "subtitle": "Lift heavier and hit new personal records (PRs).",
    // },
    {
      "title": "General Fitness",
      "subtitle": "Stay active, improve health, and feel good.",
    },
    {
      "title": "Lose Weight",
      "subtitle": "Combine strength training with fat loss.",
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: 24.w, // Responsive horizontal padding
            vertical: 16.h, // Responsive vertical padding
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Step Progress Bar (2nd step active)
              Row(
                children: List.generate(4, (index) {
                  return Expanded(
                    child: Container(
                      margin: EdgeInsets.symmetric(
                        horizontal: 4.w,
                      ), // Responsive margin
                      height: 4.h, // Responsive height
                      decoration: BoxDecoration(
                        color: index <= 1 ? Colors.green : Colors.grey[300],
                        borderRadius: BorderRadius.circular(
                          20.r,
                        ), // Responsive border radius
                      ),
                    ),
                  );
                }),
              ),
              SizedBox(height: 72.h), // Responsive vertical spacing

              Text(
                "Welcome to Embody!",
                style: TextStyle(
                  fontSize: 24.sp, // Responsive font size
                  fontWeight: FontWeight.w700,
                  fontFamily: 'Manrope',
                ),
              ),
              SizedBox(height: 8.h), // Responsive vertical spacing
              Text(
                "What is your primary goal at the gym?",
                style: TextStyle(
                  fontSize: 14.sp, // Responsive font size
                  fontWeight: FontWeight.w500,
                  fontFamily: 'Manrope',
                  color: const Color(0xFF3F3F46),
                ),
              ),
              SizedBox(height: 24.h), // Responsive vertical spacing
              // Goal Options (multi-select)
              Expanded(
                child: ListView.builder(
                  itemCount: goals.length,
                  itemBuilder: (context, index) {
                    final goal = goals[index];
                    final isSelected = selectedIndexes.contains(index);

                    return GestureDetector(
                      onTap: () {
                        setState(() {
                          if (isSelected) {
                            selectedIndexes.remove(index);
                          } else {
                            selectedIndexes.add(index);
                          }
                        });
                      },
                      child: Container(
                        margin: EdgeInsets.only(
                          bottom: 12.h,
                        ), // Responsive margin
                        padding: EdgeInsets.all(12.w), // Responsive padding
                        decoration: BoxDecoration(
                          color: const Color(0xFFF9FAFB),
                          border: Border.all(
                            color: isSelected
                                ? const Color(0xFF57C773)
                                : const Color(0xFFE5E7EB),
                            width: 1.w, // Responsive border width
                          ),
                          borderRadius: BorderRadius.circular(
                            12.r,
                          ), // Responsive border radius
                          boxShadow: isSelected
                              ? [
                                  BoxShadow(
                                    color: const Color(
                                      0xFF57C773,
                                    ).withOpacity(0.2),
                                    blurRadius: 6.r, // Responsive blur radius
                                    offset: Offset(0, 2.h), // Responsive offset
                                  ),
                                ]
                              : [],
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              goal['title']!,
                              style: TextStyle(
                                fontSize: 16.sp, // Responsive font size
                                fontWeight: FontWeight.w700,
                                fontFamily: 'Manrope',
                                color: isSelected ? Colors.green : Colors.black,
                              ),
                            ),
                            SizedBox(
                              height: 4.h,
                            ), // Responsive vertical spacing
                            Text(
                              goal['subtitle']!,
                              style: TextStyle(
                                fontSize: 13.sp, // Responsive font size
                                fontWeight: FontWeight.w500,
                                fontFamily: 'Manrope',
                                color: isSelected
                                    ? Colors.green
                                    : Colors.grey[600],
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),

              // Continue Button
              SizedBox(
                width: double.infinity,
                height: 40.h, // Responsive height
                child: ElevatedButton(
                  onPressed: selectedIndexes.isNotEmpty
                      ? () => Get.to(() => const ExperienceLevelScreen())
                      : null,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: selectedIndexes.isNotEmpty
                        ? const Color(0xFF57C773)
                        : Colors.grey,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(
                        12.r,
                      ), // Responsive border radius
                    ),
                  ),
                  child: Text(
                    "Continue",
                    style: TextStyle(
                      fontSize: 14.sp, // Responsive font size
                      fontWeight: FontWeight.w700,
                      fontFamily: 'Manrope',
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
              SizedBox(height: 10.h), // Responsive vertical spacing
              // Skip Button
              SizedBox(
                width: double.infinity,
                height: 40.h, // Responsive height
                child: OutlinedButton(
                  onPressed: () {
                    Get.to(() => const ExperienceLevelScreen());
                  },
                  style: OutlinedButton.styleFrom(
                    backgroundColor: const Color(0xFFF9FAFB),
                    side: BorderSide(
                      color: const Color(0xFFE5E7EB),
                      width: 1.w,
                    ), // Responsive border width
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(
                        12.r,
                      ), // Responsive border radius
                    ),
                  ),
                  child: Text(
                    "Skip",
                    style: TextStyle(
                      fontSize: 14.sp, // Responsive font size
                      fontWeight: FontWeight.w700,
                      fontFamily: 'Manrope',
                      color: Colors.black,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
