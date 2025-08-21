import 'package:flutter/material.dart';
import 'package:get/get.dart'; // Import GetX
import 'package:michaelcurranmc/features/bottom_nav_bar/screen/bottom_nav_bar.dart';
import 'package:permission_handler/permission_handler.dart'; // Import your BottomNavbar
import 'package:flutter_screenutil/flutter_screenutil.dart'; // Import ScreenUtil

class FinalPage extends StatelessWidget {
  const FinalPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(24.w), // Responsive padding
          child: Column(
            mainAxisAlignment:
                MainAxisAlignment.spaceBetween, // Distribute content vertically
            children: [
              // Top section: Icon and main text
              Expanded(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    // Green Circle with Lightning Bolt Icon
                    Container(
                      width: 112.w, // Responsive width
                      height: 112.h, // Responsive height
                      decoration: BoxDecoration(
                        color: Colors.green.shade100, // Light green background
                        shape: BoxShape.circle,
                      ),
                      child: Image.asset(
                        'assets/images/youallset.png',
                        width: 112.w, // Responsive width
                        height: 112.h, // Responsive height
                        fit: BoxFit.contain,
                      ),
                    ),
                    SizedBox(height: 32.h), // Responsive vertical spacing
                    // "You're All Set!" Title
                    Text(
                      "You're All Set!",
                      style: TextStyle(
                        fontFamily: 'Manrope',
                        fontWeight: FontWeight.bold,
                        fontSize: 24.sp, // Responsive font size
                        color: const Color(0xFF18181B),
                      ),
                      textAlign: TextAlign.center,
                    ),
                    SizedBox(height: 16.h), // Responsive vertical spacing
                    // Description Text with potential overlay
                    Stack(
                      alignment: Alignment.center,
                      children: [
                        Text(
                          "Your personalized gym experience is ready. Enable notifications to stay on track.",
                          style: TextStyle(
                            fontFamily: 'Manrope',
                            fontWeight: FontWeight.w500,
                            fontSize: 14.sp, // Responsive font size
                            color: Colors.grey,
                          ),
                          textAlign: TextAlign.center,
                        ),
                        // Profile picture overlay - positioned relative to the text block
                        Positioned(
                          right: 40.w, // Adjust positioning as needed with .w
                          top: 10.h, // Adjust vertical position with .h
                          child: Container(
                            width: 40.w, // Responsive width
                            height: 40.h, // Responsive height
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              border: Border.all(
                                color: Colors.white,
                                width: 2.w,
                              ), // Responsive border width
                              image: const DecorationImage(
                                image: NetworkImage(
                                  'https://placehold.co/40x40/cccccc/ffffff?text=User',
                                ), // Placeholder image
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 32.h), // Responsive vertical spacing
                    // "Select 'Allow' to receive notifications..." Text
                    Text(
                      "Select \"Allow\" to receive notifications. You'll get all the latest on:",
                      style: TextStyle(
                        fontFamily: 'Manrope',
                        fontWeight: FontWeight.w500,
                        fontSize: 14.sp, // Responsive font size
                        color: Colors.black,
                      ),
                    ),
                    SizedBox(height: 16.h), // Responsive vertical spacing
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
                              fontWeight: FontWeight.w500,
                              fontSize: 14.sp, // Responsive font size
                              color: Colors.black,
                            ),
                          ),
                          SizedBox(height: 8.h), // Responsive spacing
                          Text(
                            "• New feature updates",
                            style: TextStyle(
                              fontFamily: 'Manrope',
                              fontWeight: FontWeight.w500,
                              fontSize: 14.sp, // Responsive font size
                              color: Colors.black,
                            ),
                          ),
                          SizedBox(height: 8.h), // Responsive spacing
                          Text(
                            "• Stories from the community",
                            style: TextStyle(
                              fontFamily: 'Manrope',
                              fontWeight: FontWeight.w500,
                              fontSize: 14.sp, // Responsive font size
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
                  SizedBox(
                    width: 343.w, // Responsive width
                    height: 40.h, // Responsive height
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
                          print(
                            "Permission permanently denied, opening app settings.",
                          );
                          // Open app settings so user can enable manually
                          await openAppSettings();
                        }
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF57C773),
                        padding: EdgeInsets.zero,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(
                            12.r,
                          ), // Responsive border radius
                        ),
                      ),
                      child: Text(
                        "Allow Notifications",
                        style: TextStyle(
                          fontFamily: 'Manrope',
                          fontWeight: FontWeight.bold,
                          fontSize: 14.sp, // Responsive font size
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: 16.h), // Responsive vertical spacing
                  // Go to App Button
                  SizedBox(
                    width: 343.w, // Responsive width
                    height: 40.h, // Responsive height
                    child: OutlinedButton(
                      onPressed: () {
                        Get.offAll(() => BottomNavbar());
                        print("Go to App tapped! Navigating to BottomNavbar.");
                      },
                      style: OutlinedButton.styleFrom(
                        padding: EdgeInsets.zero,
                        side: BorderSide(
                          color: Colors.grey.shade300,
                          width: 2.w,
                        ), // Responsive border width
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(
                            12.r,
                          ), // Responsive border radius
                        ),
                      ),
                      child: Text(
                        "Go to App",
                        style: TextStyle(
                          fontFamily: 'Manrope',
                          fontWeight: FontWeight.bold,
                          fontSize: 14.sp, // Responsive font size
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
