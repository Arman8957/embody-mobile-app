import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:michaelcurranmc/features/onboarding_screen_info/finalpage.dart'; // Import your final page

class WorkoutTypeScreen extends StatefulWidget {
  const WorkoutTypeScreen({super.key});

  @override
  State<WorkoutTypeScreen> createState() => _WorkoutTypeScreenState();
}

class _WorkoutTypeScreenState extends State<WorkoutTypeScreen> {
  final List<String> workoutOptions = [
    "Upper Body",
    "Lower Body",
    "Everything",
    // "Shoulders",
    // "Arms",
    // "Full Body",
    // "ABS",
    // "Push/Pull/Legs/Split",
  ];

  final RxSet<String> selectedOptions = <String>{}.obs;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final w = constraints.maxWidth;
            final h = constraints.maxHeight;

            return SingleChildScrollView(
              child: Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: w * 0.06,
                  vertical: h * 0.04,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Step indicator
                    Row(
                      children: List.generate(4, (index) {
                        bool isActive = index <= 2;
                        return Expanded(
                          child: Container(
                            margin: const EdgeInsets.symmetric(horizontal: 4),
                            height: 4,
                            decoration: BoxDecoration(
                              color: isActive ? const Color(0xFF57C773) : Colors.grey[300],
                              borderRadius: BorderRadius.circular(20),
                            ),
                          ),
                        );
                      }),
                    ),
                    SizedBox(height: h * 0.07),

                    // Title and Subtitle block
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "What Do You Like to Train?",
                          style: const TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                            color: Colors.black,
                            fontFamily: 'Manrope',
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          "Select your favorites. We'll show you relevant content.",
                          style: const TextStyle(
                            fontSize: 14,
                            color: Colors.black,
                            fontFamily: 'Manrope',
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 30),

                    // Training options grid
                    Obx(
                          () => Wrap(
                        spacing: w * 0.04, // Responsive horizontal spacing
                        runSpacing: h * 0.02, // Responsive vertical spacing
                        children: workoutOptions
                            .map(
                              (option) => _buildOption(
                            option,
                            selectedOptions.contains(option),
                            w,
                          ),
                        )
                            .toList(),
                      ),
                    ),

                    SizedBox(height: h * 0.155), // Added space before buttons

                    // Continue Button
                    SizedBox(
                      width: w,
                      height: 46,
                      child: ElevatedButton(
                        onPressed: () {
                          print("Selected Workout Types: ${selectedOptions.toList()}");
                          Get.to(() => const FinalPage());
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF57C773),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        child: const Text(
                          "Continue",
                          style: TextStyle(
                            color: Colors.white,
                            fontFamily: 'Manrope',
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 10),
                    // Skip Button
                    SizedBox(
                      width: w,
                      height: 46,
                      child: OutlinedButton(
                        onPressed: () {
                          Get.to(() => const FinalPage());
                        },
                        style: OutlinedButton.styleFrom(
                          side: const BorderSide(color: Colors.grey),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        child: const Text(
                          "Skip",
                          style: TextStyle(
                            color: Colors.black,
                            fontFamily: 'Manrope',
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                    SizedBox(height: h * 0.04), // Final padding
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  // Modified _buildOption method to be responsive
  Widget _buildOption(String title, bool isSelected, double screenWidth) {
    return GestureDetector(
      onTap: () {
        if (selectedOptions.contains(title)) {
          selectedOptions.remove(title);
        } else {
          selectedOptions.add(title);
        }
      },
      child: Container(
        width: screenWidth * 0.4, // 40% of the screen width for each box
        height: screenWidth * 0.2, // Maintain aspect ratio
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: isSelected ? const Color(0XFFF6FCF8) : const Color(0xFFF9FAFB),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: isSelected ? const Color(0xFF57C773) : Colors.grey.shade300,
            width: 1,
          ),
        ),
        child: Text(
          title,
          textAlign: TextAlign.center,
          style: const TextStyle(
            fontFamily: 'Manrope',
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: Colors.black,
          ),
        ),
      ),
    );
  }
}