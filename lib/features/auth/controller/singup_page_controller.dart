// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:michaelcurranmc/features/auth/screen/mail_otp.dart';

// class RegistrationController extends GetxController {
//   final emailController = TextEditingController();
//   final passwordController = TextEditingController();
//   final confirmController = TextEditingController();

//   final obscurePassword = true.obs;
//   final obscureConfirm = true.obs;
//   final strength = 0.obs;

//   void checkStrength(String pass) {
//     if (pass.length >= 8) {
//       strength.value = 3;
//     } else if (pass.length >= 6) {
//       strength.value = 2;
//     } else if (pass.isNotEmpty) {
//       strength.value = 1;
//     } else {
//       strength.value = 0;
//     }
//   }

//   void validateAndGoToOTP() {
//     final email = emailController.text.trim();
//     final pass = passwordController.text;
//     final confirm = confirmController.text;

//     if (email.isEmpty || pass.isEmpty || confirm.isEmpty) {
//       _showError("Please fill all fields.");
//       return;
//     }

//     if (pass != confirm) {
//       _showError("Passwords do not match.");
//       return;
//     }

//     Get.to(() =>  OTPScreen());
//   }

//   void _showError(String message) {
//     Get.defaultDialog(
//       title: "Error",
//       middleText: message,
//       textConfirm: "OK",
//       onConfirm: () => Get.back(),
//     );
//   }

//   @override
//   void onClose() {
//     emailController.dispose();
//     passwordController.dispose();
//     confirmController.dispose();
//     super.onClose();
//   }
// }
