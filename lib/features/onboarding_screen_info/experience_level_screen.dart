import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart'; // Import ScreenUtil
import 'package:get/get.dart';
import 'package:michaelcurranmc/features/onboarding_screen_info/train_selection_screen.dart';
import 'workout_frequency_screen.dart';

class ExperienceLevelScreen extends StatefulWidget {
  const ExperienceLevelScreen({super.key});

  @override
  State<ExperienceLevelScreen> createState() => _ExperienceLevelScreenState();
}

class _ExperienceLevelScreenState extends State<ExperienceLevelScreen> {
  int? selectedIndex;

  final levels = [
    {
      "title": "Beginner",
      "subtitle": "I’m new to the gym or just getting back into it.",
    },
    {
      "title": "Intermediate",
      "subtitle": "I’m comfortable with most exercises.",
    },
    {
      "title": "Advanced",
      "subtitle": "I follow a structured training program.",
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
              // Step progress indicator (step 3 active)
              Row(
                children: List.generate(4, (index) {
                  bool isActive = index <= 2;
                  return Expanded(
                    child: Container(
                      margin: EdgeInsets.symmetric(horizontal: 4.w), // Responsive margin
                      height: 4.h, // Responsive height
                      decoration: BoxDecoration(
                        color: isActive ? Colors.green : Colors.grey[300],
                        borderRadius: BorderRadius.circular(20.r), // Responsive border radius
                      ),
                    ),
                  );
                }),
              ),

              SizedBox(height: 72.h), // Responsive vertical spacing

              // Title
              Text(
                "What’s Your Experience Level?",
                style: TextStyle(
                  fontSize: 24.sp, // Responsive font size
                  fontWeight: FontWeight.w700,
                  fontFamily: 'Manrope',
                ),
              ),
              SizedBox(height: 10.h), // Responsive vertical spacing

              // Subtitle
              Text(
                "This helps us suggest the right workouts for you.",
                style: TextStyle(
                  fontSize: 14.sp, // Responsive font size
                  fontWeight: FontWeight.w500,
                  fontFamily: 'Manrope',
                  color: const Color(0xFF3F3F46),
                ),
              ),
              SizedBox(height: 24.h), // Responsive vertical spacing

              // Experience Level Options
              ...List.generate(levels.length, (index) {
                final level = levels[index];
                final isSelected = selectedIndex == index;

                return GestureDetector(
                  onTap: () {
                    setState(() {
                      selectedIndex = index;
                    });
                  },
                  child: Container(
                    height: 95.h, // Responsive height
                    margin: EdgeInsets.only(bottom: 12.h), // Responsive margin
                    padding: EdgeInsets.all(12.w), // Responsive padding
                    decoration: BoxDecoration(
                      color: const Color(0xFFF9FAFB),
                      border: Border.all(
                        color: isSelected
                            ? const Color(0xFF57C773)
                            : const Color(0xFFE5E7EB),
                        width: 1.w, // Responsive border width
                      ),
                      borderRadius: BorderRadius.circular(12.r), // Responsive border radius
                      boxShadow: isSelected
                          ? [
                        BoxShadow(
                          color: const Color(0xFF57C773).withOpacity(0.2),
                          blurRadius: 6.r, // Responsive blur radius
                          offset: Offset(0, 2.h), // Responsive offset
                        ),
                      ]
                          : [],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          level['title']!,
                          style: TextStyle(
                            fontSize: 16.sp, // Responsive font size
                            fontWeight: FontWeight.w700,
                            fontFamily: 'Manrope',
                            color: isSelected ? Colors.green : Colors.black,
                          ),
                        ),
                        SizedBox(height: 4.h), // Responsive vertical spacing
                        Text(
                          level['subtitle']!,
                          style: TextStyle(
                            fontSize: 13.sp, // Responsive font size
                            fontWeight: FontWeight.w500,
                            fontFamily: 'Manrope',
                            color: isSelected ? Colors.green : Colors.grey[600],
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              }),

              const Spacer(),

              Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SizedBox(
                    width: double.infinity,
                    height: 40.h, // Responsive height
                    child: ElevatedButton(
                      onPressed: selectedIndex != null
                          ? () {
                        Get.to(() => const WorkoutTypeScreen());
                      }
                          : null,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: selectedIndex != null
                            ? const Color(0xFF57C773)
                            : Colors.grey,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12.r), // Responsive border radius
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
                        Get.to(() => const WorkoutTypeScreen());
                      },
                      style: OutlinedButton.styleFrom(
                        backgroundColor: const Color(0xFFF9FAFB),
                        side: BorderSide(color: const Color(0xFFE5E7EB), width: 1.w), // Responsive border width
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12.r), // Responsive border radius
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
              )
            ],
          ),
        ),
      ),
    );
  }
}