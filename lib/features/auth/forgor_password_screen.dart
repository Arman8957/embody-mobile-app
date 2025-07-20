import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ForgotPasswordScreen extends StatelessWidget {
  const ForgotPasswordScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final TextEditingController emailController = TextEditingController();
    final w = MediaQuery.of(context).size.width;
    final h = MediaQuery.of(context).size.height;

    void navigateToOtp() {
      final email = emailController.text.trim();
      if (email.isNotEmpty) {
        Get.toNamed('/forgot-otp-page', arguments: email);
      } else {
        Get.snackbar(
          "Error",
          "Please enter your email",
          backgroundColor: Colors.redAccent,
          colorText: Colors.white,
          snackPosition: SnackPosition.BOTTOM,
        );
      }
    }

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(
            horizontal: w * 0.06,
            vertical: h * 0.03,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              IconButton(
                onPressed: () => Get.back(),
                icon: const Icon(Icons.arrow_back),
              ),
              SizedBox(height: h * 0.02),
              Text(
                "Forgot Password?",
                style: TextStyle(
                  fontSize: w * 0.06,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: h * 0.01),
              Text(
                "Please enter your email",
                style: TextStyle(fontSize: w * 0.04, color: Colors.black54),
              ),
              SizedBox(height: h * 0.04),
              Text(
                "Email",
                style: TextStyle(
                  fontSize: w * 0.045,
                  fontWeight: FontWeight.w500,
                ),
              ),
              SizedBox(height: h * 0.01),
              TextField(
                controller: emailController,
                keyboardType: TextInputType.emailAddress,
                decoration: InputDecoration(
                  hintText: 'your.email@example.com',
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 15,
                    vertical: 18,
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),
              SizedBox(height: h * 0.04),
              SizedBox(
                width: double.infinity,
                height: h * 0.065,
                child: ElevatedButton(
                  onPressed: navigateToOtp,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF57C773),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  child: Text(
                    "Continue",
                    style: TextStyle(fontSize: w * 0.045, color: Colors.white),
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
