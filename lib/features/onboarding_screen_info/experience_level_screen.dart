import 'package:flutter/material.dart';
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
    final w = MediaQuery.of(context).size.width;
    final h = MediaQuery.of(context).size.height;

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: w * 0.06,
            vertical: h * 0.02,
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
                      margin: const EdgeInsets.symmetric(horizontal: 4),
                      height: 4,
                      decoration: BoxDecoration(
                        color: isActive ? Colors.green : Colors.grey[300],
                        borderRadius: BorderRadius.circular(20),
                      ),
                    ),
                  );
                }),
              ),

              SizedBox(height: h * 0.08),

              // Title
              Text(
                "What’s Your Experience Level?",
                style: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.w700,
                  fontFamily: 'Manrope',
                ),
              ),
              const SizedBox(height: 10),

              // Subtitle
              Text(
                "This helps us suggest the right workouts for you.",
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  fontFamily: 'Manrope',
                  color: Color(0xFF3F3F46),
                ),
              ),
              const SizedBox(height: 24),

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
                    height: 76,
                    margin: const EdgeInsets.only(bottom: 12),
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: const Color(0xFFF9FAFB),
                      border: Border.all(
                        color: const Color(0xFF57C773),
                        width: 1,
                      ),
                      borderRadius: BorderRadius.circular(12),
                      boxShadow: isSelected
                          ? [
                        BoxShadow(
                          color:
                          const Color(0xFF57C773).withOpacity(0.2),
                          blurRadius: 6,
                          offset: const Offset(0, 2),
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
                            fontSize: 16,
                            fontWeight: FontWeight.w700,
                            fontFamily: 'Manrope',
                            color:
                            isSelected ? Colors.green : Colors.black,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          level['subtitle']!,
                          style: TextStyle(
                            fontSize: 13,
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
              }),

              const Spacer(),

              Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SizedBox(
                    width: 343,
                    height: 40,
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
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: const Text(
                        "Continue",
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w700,
                          fontFamily: 'Manrope',
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 10),

                  // Skip Button
                  SizedBox(
                    width: 343,
                    height: 40,
                    child: OutlinedButton(
                      onPressed: () {
                        Get.to(() => const WorkoutTypeScreen());
                      },
                      style: OutlinedButton.styleFrom(
                        backgroundColor: const Color(0xFFF9FAFB),
                        side: const BorderSide(color: Color(0xFFE5E7EB)),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: const Text(
                        "Skip",
                        style: TextStyle(
                          fontSize: 14,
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
