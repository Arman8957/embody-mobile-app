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
    "Abs",
    "Push/Pull/Legs/Split",
  ];

  final RxSet<String> selectedOptions = <String>{}.obs;

  @override
  Widget build(BuildContext context) {
    final w = MediaQuery.of(context).size.width;
    final h = MediaQuery.of(context).size.height;
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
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
                        color: isActive ? Colors.green : Colors.grey[300],
                        borderRadius: BorderRadius.circular(20),
                      ),
                    ),
                  );
                }),
              ),
              SizedBox(height: h * 0.06),
              Text(
                "What Do You Like to Train?",
                style: textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
              const SizedBox(height: 10),
              Text(
                "Select your favorites. We'll show you relevant content.",
                style: textTheme.bodyMedium?.copyWith(color: Colors.black),
              ),
              const SizedBox(height: 30),

              // Training options grid
              Obx(
                    () => Wrap(
                  spacing: w * 0.06,
                  runSpacing: h * 0.03,
                  children: workoutOptions
                      .map(
                        (option) => _buildOption(
                      option,
                      w,
                      h,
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
                  // You might want to pass selectedOptions if needed on the next screen
                  print("Selected Workout Types: ${selectedOptions.toList()}");
                  Get.to(() => const FinalPage()); // Navigate to FinalPageScreen
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green,
                  minimumSize: const Size.fromHeight(50),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: Text(
                  "Continue",
                  style: textTheme.titleMedium?.copyWith(color: Colors.white),
                ),
              ),
              const SizedBox(height: 10),

              // Skip Button
              OutlinedButton(
                onPressed: () {
                  Get.to(() => const FinalPage()); // Navigate to FinalPageScreen
                },
                style: OutlinedButton.styleFrom(
                  side: BorderSide(color: Colors.grey.shade400),
                  minimumSize: const Size.fromHeight(50),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: Text("Skip", style: textTheme.titleMedium),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildOption(String title, double w, double h, bool isSelected) {
    return GestureDetector(
      onTap: () {
        if (selectedOptions.contains(title)) {
          selectedOptions.remove(title);
        } else {
          selectedOptions.add(title);
        }
      },
      child: Container(
        width: (w - (w * 0.06 * 3)) / 2, // two columns
        height: h * 0.08,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: isSelected ? const Color(0xFFFFE4E9) : const Color(0xFFFFF0F3),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: isSelected ? Colors.green : Colors.transparent,
            width: 2,
          ),
        ),
        child: Text(
          title,
          textAlign: TextAlign.center,
          style: const TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    );
  }
}

// Assuming your lib/features/onboarding_screen_info/finalpage.dart looks something like this:
// If the actual file has a different class name, please update the import and usage accordingly.
// finalpage.dart
// import 'package:flutter/material.dart';
// import 'package:get/get.dart'; // Potentially needed if you use GetX in FinalPageScreen

// class FinalPageScreen extends StatelessWidget {
//   const FinalPageScreen({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: const Text('Welcome!')),
//       body: const Center(
//         child: Text(
//           "You've completed the onboarding!",
//           style: TextStyle(fontSize: 20),
//         ),
//       ),
//     );
//   }
// }