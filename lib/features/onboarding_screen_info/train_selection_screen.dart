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
    "Chest",
    "Back",
    "Legs",
    "Shoulders",
    "Arms",
    "Full Body",
    "ABS",
    "Push/Pull/Legs/Split",
  ];

  final RxSet<String> selectedOptions = <String>{}.obs;

  @override
  Widget build(BuildContext context) {
    final w = MediaQuery.of(context).size.width;
    final h = MediaQuery.of(context).size.height;
    // textTheme is not strictly used after fixed sizes, but can be kept if needed elsewhere

    return Scaffold(
      backgroundColor: Colors.white, // Or the specific F6FCF8 if desired for this screen
      body: SafeArea(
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

              // Title and Subtitle block (343x92)
              SizedBox(
                width: 343,
                height: 92,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start, // Align children to the start (left)
                  children: [
                    Text(
                      "What Do You Like to Train?",
                      textAlign: TextAlign.start,
                      style: const TextStyle(
                        fontSize: 24, // Adjusted font size to fit within 92 height
                        fontWeight: FontWeight.bold,
                        color: Colors.black,
                        fontFamily: 'Manrope', // Ensure the font family is consistent
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      "Select your favorites. We'll show you relevant content.",
                      textAlign: TextAlign.start, // Align to start
                      style: const TextStyle(
                        fontSize: 14, // Adjusted font size to fit within 92 height
                        color: Colors.black,
                        fontFamily: 'Manrope', // Added Manrope font family for consistency
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 30),

              // Training options grid
              Obx(
                    () => Wrap(
                  spacing: 10, // Fixed horizontal spacing between boxes
                  runSpacing: 20, // Fixed vertical spacing between rows
                  children: workoutOptions
                      .map(
                        (option) => _buildOption(
                      option,
                      selectedOptions.contains(option),
                    ),
                  )
                      .toList(),
                ),
              ),

              const Spacer(),

              // Continue Button
              ElevatedButton(
                onPressed: () {
                  print("Selected Workout Types: ${selectedOptions.toList()}");
                  Get.to(() => const FinalPage());
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF57C773), // Use consistent green color
                  minimumSize: const Size(343, 43), // Set fixed width and height here
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(6),
                  ),
                ),
                child: const Text(
                  "Continue",
                  style: TextStyle(
                    color: Colors.white,
                    fontFamily: 'Manrope',
                    fontSize: 14, // Changed to 14px
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              const SizedBox(height: 10),
              OutlinedButton(
                onPressed: () {
                  Get.to(() => const FinalPage());
                },
                style: OutlinedButton.styleFrom(
                  side: const BorderSide(color: Colors.grey), // Changed to a simple grey for consistency
                  minimumSize: const Size(343, 43), // Set fixed width and height here
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(6),
                  ),
                ),
                child: const Text(
                  "Skip",
                  style: TextStyle(
                    color: Colors.black, // Default text color for outlined button
                    fontFamily: 'Manrope',
                    fontSize: 14, // Changed to 14px
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Modified _buildOption method
  Widget _buildOption(String title, bool isSelected) {
    return GestureDetector(
      onTap: () {
        // Debugging print to confirm taps are registering
        print('Option "$title" tapped! Currently selected: $isSelected');
        if (selectedOptions.contains(title)) {
          selectedOptions.remove(title);
        } else {
          selectedOptions.add(title);
        }
      },
      child: Container(
        width: 160, // Fixed width: 160
        height: 80, // Fixed height: 80
        alignment: Alignment.center,
        decoration: BoxDecoration(
          // Background color for selection feedback (reverted to distinct colors)
          color: isSelected ? const Color(0XFFF6FCF8) : const Color(0xFFF9FAFB),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: isSelected ? const Color(0xFF57C773) : Colors.grey.shade300, // Border: 1px, #57C773 when selected, subtle grey when not
            width: 1, // Border width: 1px
          ),
        ),
        child: Text(
          title,
          textAlign: TextAlign.center,
          style: const TextStyle(
            fontFamily: 'Manrope', // Font: Manrope
            fontSize: 16, // Font size: 16px
            fontWeight: FontWeight.bold, // Font weight: Bold
            color: Colors.black, // Text color: Black
          ),
        ),
      ),
    );
  }
}