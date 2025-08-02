import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:michaelcurranmc/features/auth/conctroller/forgot_otp_page_cpntroller.dart';

class ForgotOtpPage extends StatelessWidget {
  final String email;
  const ForgotOtpPage({super.key, required this.email});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<ForgotOtpController>(
      init: ForgotOtpController(email),
      builder: (controller) {
        return Scaffold(
          backgroundColor: Colors.white,
          body: SafeArea(
            child: LayoutBuilder(
              builder: (context, constraints) {
                final w = constraints.maxWidth;
                final h = constraints.maxHeight;

                return SingleChildScrollView(
                  child: Padding(
                    padding: EdgeInsets.symmetric(horizontal: w * 0.06),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(height: h * 0.02),
                        GestureDetector(
                          onTap: () => Get.back(),
                          child: const Icon(Icons.arrow_back, color: Colors.black),
                        ),
                        SizedBox(height: h * 0.03),
                        Text(
                          "Send OTP Code",
                          style: TextStyle(
                            fontFamily: 'Manrope',
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(height: h * 0.01),
                        Text(
                          "Enter the 6-digit code sent to\n$email",
                          style: TextStyle(
                            fontFamily: 'Manrope',
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                            color: Colors.black54,
                          ),
                        ),
                        SizedBox(height: h * 0.03),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: List.generate(6, (index) {
                            return SizedBox(
                              width: w / 8,
                              height: w / 8,
                              child: TextField(
                                controller: controller.controllers[index],
                                focusNode: controller.focusNodes[index],
                                keyboardType: TextInputType.number,
                                maxLength: 1,
                                textAlign: TextAlign.center,
                                onChanged: (value) => controller.onChanged(value, index),
                                style: const TextStyle(
                                  fontSize: 16,
                                  fontFamily: 'Manrope',
                                  fontWeight: FontWeight.w600,
                                ),
                                decoration: InputDecoration(
                                  counterText: "",
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(12),
                                    borderSide: const BorderSide(color: Color(0xFFD2D6DB)),
                                  ),
                                  enabledBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(12),
                                    borderSide: const BorderSide(color: Color(0xFFD2D6DB)),
                                  ),
                                  focusedBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(12),
                                    borderSide: const BorderSide(color: Color(0xFF57C773), width: 2),
                                  ),
                                  filled: true,
                                  fillColor: const Color(0xFFF9FAFB),
                                  contentPadding: EdgeInsets.zero,
                                ),
                              ),
                            );
                          }),
                        ),
                        SizedBox(height: h * 0.03),
                        Row(
                          children: [
                            Image.asset(
                              'assets/images/clockotp.png',
                              width: 24,
                              height: 24,
                              fit: BoxFit.contain,
                            ),
                            SizedBox(width: w * 0.02),
                            Text(
                              "00:${controller.secondsRemaining.toString().padLeft(2, '0')}",
                              style: TextStyle(
                                fontFamily: 'Manrope',
                                fontSize: 14,
                                fontWeight: FontWeight.w500,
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
                                onTap: controller.secondsRemaining == 0 ? controller.startCountdown : null,
                                child: Text(
                                  "Resend Code",
                                  style: TextStyle(
                                    fontFamily: 'Manrope',
                                    fontSize: 14,
                                    fontWeight: FontWeight.w500,
                                    color: controller.secondsRemaining > 0
                                        ? Colors.grey
                                        : const Color(0xFF57C773),
                                    decoration: controller.secondsRemaining > 0
                                        ? TextDecoration.lineThrough
                                        : TextDecoration.none,
                                  ),
                                ),
                              ),
                              SizedBox(height: h * 0.02),
                              SizedBox(
                                width: w,
                                height: 48,
                                child: ElevatedButton(
                                  onPressed: controller.isOtpComplete
                                      ? () => Get.toNamed('/reset-password')
                                      : null,
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: controller.isOtpComplete
                                        ? const Color(0xFF57C773)
                                        : Colors.grey,
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                  ),
                                  child: Text(
                                    "Continue",
                                    style: TextStyle(
                                      fontSize: 14,
                                      fontWeight: FontWeight.w600,
                                      fontFamily: 'Manrope',
                                      color: Colors.white,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        );
      },
    );
  }
}