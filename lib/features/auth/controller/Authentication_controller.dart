// ignore_for_file: avoid_print

import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:michaelcurranmc/core/models/signup_response_nodel.dart';
import 'package:michaelcurranmc/core/models/user_model.dart';
import 'package:michaelcurranmc/core/utils/constants/api_constants.dart';
import 'package:michaelcurranmc/features/screen/mail_otp.dart';
import 'package:michaelcurranmc/routes/app_routes.dart';

class Authcontroller extends GetxController {
  // 🎛️ Form Controllers
  final nameController = TextEditingController(); // 👤 Name input
  final emailController = TextEditingController(); // 📧 Email input
  final passwordController = TextEditingController();
  final confirmController = TextEditingController();
  // 🌐 API Configuration
  // static const String baseUrl = 'https://embody-michaelcurranmc.onrender.com';
  static const String signupEndpoint = '/auth/signup';
  static const String loginEndpoint = '/auth/signin';
  RxBool isloading = false.obs;
  final RxString errorMessage = ''.obs; // ❌ Error message
  final Rx<User?> currentUser = Rx<User?>(null); // 👤 Current user data
  final RxString accessToken = ''.obs; // 🔑 JWT token
  final RxString refreshtoken = ''.obs;
  RxBool isEmailVerified = false.obs;

  // Signup Function
  Future<void> signup() async {
    // if (!_validateForm()) return; // 🚫 Stop if validation fails
    try {
      isloading.value = true; // ⏳ Start loading
      // clearError();
      // 📦 Prepare request body
      final requestBody = {
        'name': "JihadMugdho",
        'email': emailController.text.trim().toLowerCase(),
        'password': passwordController.text.trim(),
        'displayName': "Mugdho",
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
        final jsonResponse = jsonDecode(response.body);
        final signupResponse = SignupResponse.fromJson(jsonResponse);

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

        // // 🧹 Clear form
        // _clearForm();
        // 🔄 Navigate to dashboard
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
      isloading.value = true; // ⏳ Start loading

      // 📦 Prepare request body (only email and password)
      final requestBody = {
        'email': emailController.text.trim().toLowerCase(),
        'password': passwordController.text.trim(),
      };

      print('🔑 Sending login request...');
      print(
        '📦 Request body: ${requestBody['email']} + password',
      ); // 🔐 Don't log password

      // 🌐 Make HTTP POST request
      final response = await http
          .post(
            Uri.parse('$baseurl$loginEndpoint'),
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
        final jsonResponse = jsonDecode(response.body);
        final loginResponse = LoginResponse.fromJson(jsonResponse);

        // 💾 Store user data and token
        currentUser.value = loginResponse.user;
        accessToken.value = loginResponse.accessToken;
        isEmailVerified =
            loginResponse.user.isVerified.obs; // Changed from user1 to user

        // refreshtoken.value = loginResponse.;

        print('✅ Login successful: ${loginResponse.message}');
        print("Access token: ${loginResponse.accessToken}");
        // print("Refresh Token : ${loginResponse.}");
        print("email verify :${loginResponse.isEmailVerified}");
        if (isEmailVerified.value == true) {
          Get.snackbar(
            '🎉 Welcome Back!',
            'Login successful',

            backgroundColor: Colors.green,
            colorText: Colors.white,
            icon: const Icon(Icons.check_circle, color: Colors.white),
            duration: const Duration(seconds: 3),
          );
          Get.toNamed(AppRoute.basicInfo);
          passwordController.clear();
          emailController.clear();
        }
      } else {
        // ❌ Handle error response
        final errorResponse = jsonDecode(response.body);
        final errorMsg = errorResponse['message'] ?? 'Login failed';

        errorMessage.value = '❌ $errorMsg';
        print('❌ Login failed: $errorMsg');

        // 🚨 Show error snackbar
        Get.snackbar(
          '❌ Login Failed',
          errorMsg,
          backgroundColor: Colors.red,
          colorText: Colors.white,
          icon: const Icon(Icons.error, color: Colors.white),
          duration: const Duration(seconds: 4),
        );
      }
    } catch (e) {
      // 💥 Handle exceptions
      print('💥 Login error: $e');

      Get.snackbar(
        '💥 Connection Error',
        e.toString(),
        backgroundColor: Colors.red,
        colorText: Colors.white,
        icon: const Icon(Icons.warning, color: Colors.white),
        duration: const Duration(seconds: 4),
      );
    } finally {
      isloading.value = false; // ⏳❌ Stop loading
    }
    update();
  }
}

// 📋 Login Response Model
class LoginResponse {
  final String message; // 💬 Response message
  final String accessToken; // 🔑 JWT access token
  final User user; // 👤 User data
  final RxBool isEmailVerified;

  LoginResponse({
    required this.isEmailVerified,
    required this.message,
    required this.accessToken,
    required this.user,
  });

  // 📥 Create from JSON response
  factory LoginResponse.fromJson(Map<String, dynamic> json) {
    return LoginResponse(
      isEmailVerified: json['isVerified'] ?? false,
      message: json['message'] ?? '',
      accessToken: json['access_token'] ?? '',
      user:   User(
      id: json['id'] ?? '',
      email: json['email'] ?? '',
      displayName: json['displayName'] ?? '',
      role: json['role'] ?? 'user',
      isVerified: json['isVerified'] ?? false,
      createdAt: json['createdAt'] ?? '',
    ),
    );
  }
}
class User {
  final String id; // 🆔 User ID
  final String email; // 📧 User email
  final String displayName; // 👤 Display name
  final String role; // 🎭 User role
  final bool isVerified; // ✅ Email verification status
  final String createdAt; // 📅 Account creation date

  User({
    required this.id,
    required this.email,
    required this.displayName,
    required this.role,
    required this.isVerified,
    required this.createdAt,
});}