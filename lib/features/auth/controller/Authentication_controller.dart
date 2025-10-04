import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:michaelcurranmc/core/models/user_signin.dart' hide User;
import 'package:michaelcurranmc/core/models/user_signup.dart';
import 'package:michaelcurranmc/core/services/storage_service.dart';
import 'package:michaelcurranmc/core/utils/constants/api_constants.dart';
import 'package:michaelcurranmc/core/utils/logging/logger.dart';
import 'package:michaelcurranmc/features/auth/screen/mail_otp.dart';
import 'package:michaelcurranmc/routes/app_routes.dart';

class Authcontroller extends GetxController {
  // 🎛️ Form Controllers
  final nameController = TextEditingController(); // 👤 Name input
  final displayNameController = TextEditingController();
  final emailController = TextEditingController(); // 📧 Email input
  final passwordController = TextEditingController();
  final confirmController = TextEditingController();

  // 🌐 API Configuration
  static const String signupEndpoint = '/auth/signup';
  static const String loginEndpoint = '/auth/signin';
  RxBool isloading = false.obs;
  final RxString errorMessage = ''.obs; // ❌ Error message
  // final Rx<User?> currentUser = Rx<User?>(null); // 👤 Current user data
  final RxString accessToken = ''.obs; // 🔑 JWT token
  final RxString refreshtoken = ''.obs;
  RxBool isEmailVerified = false.obs;
  RxString userid = ''.obs;

  // Signup Function
  Future<void> signup() async {
    // if (!_validateForm()) return; // 🚫 Stop if validation fails
    try {
      isloading.value = true; // ⏳ Start loading
      // clearError();
      // 📦 Prepare request body
      final requestBody = {
        'name': nameController.text.trim().toLowerCase(),
        'email': emailController.text.trim().toLowerCase(),
        'password': passwordController.text.trim(),
        'displayName': displayNameController.text.trim().toLowerCase(),
        'role': 'user', // 👔 Default role
      };
      print('🚀 Sending signup request...');
      print('📦 Request body: $requestBody');

      // 🌐 Make HTTP POST request
      final response = await http
          .post(
            Uri.parse('$baseurl$signupEndpoint'),
            headers: {
              'Content-Type': 'application/json',
              'Accept': 'application/json',
            },
            body: jsonEncode(requestBody),
          )
          .timeout(
            const Duration(seconds: 30), // ⏱️ 30 second timeout
            onTimeout: () {
              throw Exception('⏱️ Request timeout. Please try again.');
            },
          );

      print('📡 Response status: ${response.statusCode}');
      print('📋 Response body: ${response.body}');

      // ✅ Handle successful response
      if (response.statusCode == 200 || response.statusCode == 201) {
        print('Decoding..');
        final jsonResponse = jsonDecode(response.body);
        print('Decoaded......');

        print('Sign up json loading...');
        final signupResponse = User.fromJson(jsonResponse);
        AppLoggerHelper.debug(signupResponse.user.email.toString());
        print('Sign up json loaded........');

        // 💾 Store user data and token
        // currentUser.value = signupResponse.user;
        accessToken.value = signupResponse.accessToken;
        isEmailVerified = signupResponse.user.isVerified.obs;

        print('✅ Signup successful: ${signupResponse.message}');

        // 🎉 Show success message
        Get.snackbar(
          '🎉 Success',
          signupResponse.message,
          backgroundColor: Colors.green,
          colorText: Colors.white,
          icon: const Icon(Icons.check_circle, color: Colors.white),
        );

        // 🔄 Navigate to verification email
        Get.to(
          OTPScreen(
            email: emailController.text,
            password: passwordController.text,
          ),
        );
      } else {
        // ❌ Handle error response
        final errorResponse = jsonDecode(response.body);
        final errorMsg = errorResponse['message'] ?? 'Signup failed';

        errorMessage.value = '❌ $errorMsg';
        print('❌ Signup failed: $errorMsg');

        // 🚨 Show error snackbar
        Get.snackbar(
          '❌ Error',
          errorMsg,
          backgroundColor: Colors.red,
          colorText: Colors.white,
          icon: const Icon(Icons.error, color: Colors.white),
        );
      }
    } catch (e) {
      // 💥 Handle exceptions
      print('💥 Signup error: $e');
      errorMessage.value = '💥 ${e.toString()}';

      Get.snackbar(
        '💥 Error',
        e.toString(),
        backgroundColor: Colors.red,
        colorText: Colors.white,
        icon: const Icon(Icons.warning, color: Colors.white),
      );
    } finally {
      isloading.value = false; // ⏳❌ Stop loading
    }
    update();
  }

  // 🔑 Login API call
  Future<void> login() async {
    try {
      if (emailController.text.isEmpty || passwordController.text.isEmpty) {
        Get.snackbar(
          '❌ Missing Fields',
          'Please enter both email and password',
          backgroundColor: Colors.red,
          colorText: Colors.white,
        );
        return;
      }

      isloading.value = true;

      final response = await http.post(
        Uri.parse('$baseurl$loginEndpoint'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'email': emailController.text.trim().toLowerCase(),
          'password': passwordController.text.trim(),
        }),
      );

      if (response.statusCode == 200) {
        final loginResponse = UserSignin.fromJson(jsonDecode(response.body));

        // Store data
        // currentUser.value = loginResponse.user;
        accessToken.value = loginResponse.accessToken;
        userid.value = loginResponse.user.id;
        // refreshToken.value = loginResponse.refreshToken;

        await StorageService.saveToken(
          loginResponse.accessToken,
          loginResponse.refreshToken,
          loginResponse.user.id,
          loginResponse.user.isVerified,
        );

        // Check email verification
        if (loginResponse.user.isVerified) {
          Get.snackbar(
            '✅ Email Verified',
            'Welcome Back!',
            backgroundColor: Colors.green,
            colorText: Colors.white,
          );
          Get.toNamed(AppRoute.basicInfo);
          emailController.clear();
          passwordController.clear();
        } else {
          Get.snackbar(
            '⚠️ Email Not Verified',
            'Please check your email',
            backgroundColor: Colors.red,
            colorText: Colors.white,
          );
        }
      } else {
        final error = jsonDecode(response.body)['message'] ?? 'Login failed';
        Get.snackbar(
          '❌ Login Failed',
          error,
          backgroundColor: Colors.red,
          colorText: Colors.white,
        );
      }
    } catch (e) {
      Get.snackbar(
        '💥 Error',
        e.toString(),
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    } finally {
      isloading.value = false;
      update();
    }
  }
}
