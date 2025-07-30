import 'package:flutter/material.dart';
import 'package:get/get.dart'; // Import GetX
import 'package:michaelcurranmc/features/bottom_nav_bar/screen/bottom_nav_bar.dart'; // Import your BottomNavbar

class FinalPage extends StatelessWidget {
  const FinalPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween, // Distribute content vertically
            children: [
              // Top section: Icon and main text
              Expanded(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    // Green Circle with Lightning Bolt Icon
                    Container(
                      width: 120,
                      height: 120,
                      decoration: BoxDecoration(
                        color: Colors.green.shade100, // Light green background
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        Icons.flash_on, // Lightning bolt icon
                        color: Colors.green.shade600, // Darker green icon
                        size: 60,
                      ),
                    ),
                    const SizedBox(height: 32),
                    // "You're All Set!" Title
                    const Text(
                      "You're All Set!",
                      style: TextStyle(
                        fontSize: 32,
                        fontWeight: FontWeight.bold,
                        color: Colors.black,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 16),
                    // Description Text with potential overlay
                    Stack(
                      alignment: Alignment.center,
                      children: [
                        const Text(
                          "Your personalized gym experience is ready. Enable notifications to stay on track.",
                          style: TextStyle(
                            fontSize: 16,
                            color: Colors.grey,
                          ),
                          textAlign: TextAlign.center,
                        ),
                        // Profile picture overlay - positioned relative to the text block
                        Positioned(
                          right: MediaQuery.of(context).size.width * 0.15, // Adjust positioning as needed
                          top: 10, // Adjust vertical position
                          child: Container(
                            width: 40,
                            height: 40,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              border: Border.all(color: Colors.white, width: 2), // White border
                              image: DecorationImage(
                                image: NetworkImage('https://placehold.co/40x40/cccccc/ffffff?text=User'), // Placeholder image
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 32),
                    // "Select 'Allow' to receive notifications..." Text
                    const Text(
                      "Select \"Allow\" to receive notifications. You'll get all the latest on:",
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.black,
                      ),
                    ),
                    const SizedBox(height: 16),
                    // Bullet Points
                    const Align(
                      alignment: Alignment.centerLeft,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "• Your monthly stats",
                            style: TextStyle(fontSize: 16, color: Colors.black),
                          ),
                          SizedBox(height: 8),
                          Text(
                            "• New feature updates",
                            style: TextStyle(fontSize: 16, color: Colors.black),
                          ),
                          SizedBox(height: 8),
                          Text(
                            "• Stories from the community",
                            style: TextStyle(fontSize: 16, color: Colors.black),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              // Bottom section: Buttons
              Column(
                children: [
                  // Allow Notifications Button
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () {
                        // Handle allow notifications logic
                        print("Allow Notifications tapped!");
                        // You might want to navigate to the app after this, or just close a dialog/permission request
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.green.shade600, // Green background
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12), // Rounded corners
                        ),
                      ),
                      child: const Text(
                        "Allow Notifications",
                        style: TextStyle(
                          fontSize: 18,
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  // Go to App Button
                  SizedBox(
                    width: double.infinity,
                    child: OutlinedButton(
                      onPressed: () {
                        // Navigate to BottomNavbar and clear all previous routes
                        // This is commonly done when the user completes an onboarding flow
                        Get.offAll(() => BottomNavbar());
                        print("Go to App tapped! Navigating to BottomNavbar.");
                      },
                      style: OutlinedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        side: BorderSide(color: Colors.grey.shade300, width: 2), // Grey border
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12), // Rounded corners
                        ),
                      ),
                      child: const Text(
                        "Go to App",
                        style: TextStyle(
                          fontSize: 18,
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}