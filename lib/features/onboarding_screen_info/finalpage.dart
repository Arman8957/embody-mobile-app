import 'package:flutter/material.dart';
import 'package:get/get.dart'; // Import GetX
import 'package:michaelcurranmc/features/bottom_nav_bar/screen/bottom_nav_bar.dart';
import 'package:permission_handler/permission_handler.dart'; // Import your BottomNavbar

class FinalPage extends StatelessWidget {
  const FinalPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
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
                      width: 112,
                      height: 112,
                      decoration: BoxDecoration(
                        color: Colors.green.shade100, // Light green background
                        shape: BoxShape.circle,
                      ),
                      child: Image.asset('assets/images/youallset.png',
                      width: 112,
                      height: 112,
                      fit: BoxFit.contain,
                      ),
                    ),
                    const SizedBox(height: 32),
                    // "You're All Set!" Title
                    Text(
                      "You're All Set!",
                      style: TextStyle(
                        fontFamily: 'Manrope',
                        fontWeight: FontWeight.bold, // or FontWeight.w700 if using weights
                        fontSize: 24,
                        color: Color(0xFF18181B),
                      ),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 16),
                    // Description Text with potential overlay
                    Stack(
                      alignment: Alignment.center,
                      children: [
                        Text(
                          "Your personalized gym experience is ready. Enable notifications to stay on track.",
                          style: TextStyle(
                            fontFamily: 'Manrope',
                            fontWeight: FontWeight.w500, // Medium weight
                            fontSize: 14,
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
                    Text(
                      "Select \"Allow\" to receive notifications. You'll get all the latest on:",
                      style: TextStyle(
                        fontFamily: 'Manrope',
                        fontWeight: FontWeight.w500, // Medium weight
                        fontSize: 14,
                        color: Colors.black,
                      ),
                    ),
                    const SizedBox(height: 16),
                    // Bullet Points
                    Align(
                      alignment: Alignment.centerLeft,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "• Your monthly stats",
                            style: TextStyle(
                              fontFamily: 'Manrope',
                              fontWeight: FontWeight.w500, // Medium
                              fontSize: 14,
                              color: Colors.black,
                            ),
                          ),
                          SizedBox(height: 8),
                          Text(
                            "• New feature updates",
                            style: TextStyle(
                              fontFamily: 'Manrope',
                              fontWeight: FontWeight.w500,
                              fontSize: 14,
                              color: Colors.black,
                            ),
                          ),
                          SizedBox(height: 8),
                          Text(
                            "• Stories from the community",
                            style: TextStyle(
                              fontFamily: 'Manrope',
                              fontWeight: FontWeight.w500,
                              fontSize: 14,
                              color: Colors.black,
                            ),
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


                  // - - - - - Firebase Account Needed For Notification Push - - - - - - //


                  SizedBox(
                    width: 343,
                    height: 40,
                    child: ElevatedButton(
                      onPressed: () async {
                        final status = await Permission.notification.request();

                        if (status.isGranted) {
                          print("Notification permission granted!");
                          // You can proceed with enabling notifications in your app
                        } else if (status.isDenied) {
                          print("Notification permission denied.");
                          // Optionally show a message or prompt user again
                        } else if (status.isPermanentlyDenied) {
                          print("Permission permanently denied, opening app settings.");
                          // Open app settings so user can enable manually
                          await openAppSettings();
                        }
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF57C773), // Hex color #57C773
                        padding: EdgeInsets.zero,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: const Text(
                        "Allow Notifications",
                        style: TextStyle(
                          fontFamily: 'Manrope',
                          fontWeight: FontWeight.bold,
                          fontSize: 14,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  // Go to App Button
                  SizedBox(
                    width: 343,
                    height: 40,
                    child: OutlinedButton(
                      onPressed: () {
                        Get.offAll(() => BottomNavbar());
                        print("Go to App tapped! Navigating to BottomNavbar.");
                      },
                      style: OutlinedButton.styleFrom(
                        padding: EdgeInsets.zero, // Remove extra padding, fixed height
                        side: BorderSide(color: Colors.grey.shade300, width: 2),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: const Text(
                        "Go to App",
                        style: TextStyle(
                          fontFamily: 'Manrope',
                          fontWeight: FontWeight.bold,
                          fontSize: 14,
                          color: Colors.black,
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