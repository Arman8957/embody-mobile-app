import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:michaelcurranmc/features/auth/conctroller/forgot_otp_page_cpntroller.dart';

class ForgotOtpPage extends StatelessWidget {
  final String email;
  const ForgotOtpPage({super.key, required this.email});

  @override
  Widget build(BuildContext context) {
    final w = MediaQuery.of(context).size.width;
    final h = MediaQuery.of(context).size.height;

    return GetBuilder<ForgotOtpController>(
      init: ForgotOtpController(email),
      builder: (controller) {
        return Scaffold(
          backgroundColor: Colors.white,
          body: SafeArea(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: w * 0.06),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 16),
                  GestureDetector(
                    onTap: () => Get.back(),
                    child: const Icon(Icons.arrow_back, color: Colors.black),
                  ),
                  const Divider(),
                  SizedBox(height: h * 0.02),
                  Text(
                    "OTP Code Sent",
                    style: TextStyle(
                      fontSize: w * 0.07,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: h * 0.01),
                  Text(
                    "Enter the 6-digit code sent to\n$email",
                    style: TextStyle(
                      fontSize: w * 0.045,
                      color: Colors.grey[700],
                    ),
                  ),
                  SizedBox(height: h * 0.03),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: List.generate(6, (index) {
                      return SizedBox(
                        width: w * 0.12,
                        height: h * 0.075,
                        child: TextField(
                          controller: controller.controllers[index],
                          focusNode: controller.focusNodes[index],
                          keyboardType: TextInputType.number,
                          maxLength: 1,
                          textAlign: TextAlign.center,
                          onChanged: (value) =>
                              controller.onChanged(value, index),
                          style: TextStyle(fontSize: w * 0.05),
                          decoration: InputDecoration(
                            counterText: "",
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),
                        ),
                      );
                    }),
                  ),
                  SizedBox(height: h * 0.03),
                  Row(
                    children: [
                      const Icon(Icons.access_time, color: Colors.blue),
                      SizedBox(width: w * 0.02),
                      Text(
                        "00:${controller.secondsRemaining.toString().padLeft(2, '0')}",
                        style: TextStyle(
                          fontSize: w * 0.045,
                          color: controller.secondsRemaining > 0
                              ? Colors.blue
                              : Colors.grey,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: h * 0.03),
                  Center(
                    child: Column(
                      children: [
                        GestureDetector(
                          onTap: controller.secondsRemaining == 0
                              ? controller.startCountdown
                              : null,
                          child: Text(
                            "Resend Code",
                            style: TextStyle(
                              fontSize: w * 0.045,
                              color: controller.secondsRemaining > 0
                                  ? Colors.grey
                                  : const Color(0xFF57C773),
                              decoration: controller.secondsRemaining > 0
                                  ? TextDecoration.none
                                  : TextDecoration.underline,
                            ),
                          ),
                        ),
                        SizedBox(height: h * 0.02),
                        ElevatedButton(
                          onPressed: controller.isOtpComplete
                              ? () => Get.toNamed('/reset-password')
                              : null,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: controller.isOtpComplete
                                ? const Color(0xFF57C773)
                                : Colors.grey,
                            minimumSize: Size(w * 0.8, h * 0.065),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          child: Text(
                            "Continue",
                            style: TextStyle(
                              fontSize: w * 0.045,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
