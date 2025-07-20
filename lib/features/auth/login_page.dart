import 'package:flutter/material.dart';
import 'package:get/get.dart';

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    final w = MediaQuery.of(context).size.width;
    final h = MediaQuery.of(context).size.height;

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Stack(
          children: [
            SingleChildScrollView(
              padding: EdgeInsets.symmetric(
                horizontal: w * 0.06,
                vertical: h * 0.02,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Align(
                    alignment: Alignment.centerLeft,
                    child: IconButton(
                      icon: Icon(Icons.arrow_back),
                      iconSize: w * 0.07,
                      onPressed: () => Get.back(),
                    ),
                  ),
                  SizedBox(height: h * 0.015),

                  Image.asset('assets/icons/logo1.png', height: h * 0.09),
                  SizedBox(height: h * 0.03),

                  Text(
                    "Log In to Embody",
                    style: TextStyle(
                      fontSize: w * 0.06,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                  ),
                  SizedBox(height: h * 0.035),

                  Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      "Email",
                      style: TextStyle(
                        fontSize: w * 0.04,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                  SizedBox(height: h * 0.008),

                  TextField(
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
                  SizedBox(height: h * 0.025),

                  Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      "Password",
                      style: TextStyle(
                        fontSize: w * 0.04,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                  SizedBox(height: h * 0.008),

                  TextField(
                    obscureText: true,
                    decoration: InputDecoration(
                      hintText: 'Enter your password',
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 15,
                        vertical: 18,
                      ),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                  ),
                  SizedBox(height: h * 0.015),

                  Align(
                    alignment: Alignment.centerRight,
                    child: TextButton(
                      onPressed: () {
                        Get.toNamed('/forgot-password');
                      },
                      child: Text(
                        "Forgot Password?",
                        style: TextStyle(
                          fontSize: w * 0.035,
                          color: const Color(0xFF57C773),
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: h * 0.005),

                  ElevatedButton(
                    onPressed: () {
                      // Login logic here
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF57C773),
                      foregroundColor: Colors.white,
                      minimumSize: Size(double.infinity, h * 0.065),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    child: Text("Login", style: TextStyle(fontSize: w * 0.045)),
                  ),
                  SizedBox(height: h * 0.025),

                  Row(
                    children: [
                      Expanded(child: Divider(color: Colors.black54)),
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 10),
                        child: Text(
                          "or",
                          style: TextStyle(
                            fontSize: w * 0.04,
                            color: Colors.black87,
                          ),
                        ),
                      ),
                      Expanded(child: Divider(color: Colors.black54)),
                    ],
                  ),
                  SizedBox(height: h * 0.025),

                  OutlinedButton(
                    onPressed: () {
                      // Google login logic
                    },
                    style: OutlinedButton.styleFrom(
                      side: const BorderSide(color: Color(0xFF57C773)),
                      minimumSize: Size(double.infinity, h * 0.065),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                      foregroundColor: Colors.black,
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Image.asset('assets/icons/google_icon.png', height: 24),
                        SizedBox(width: 8),
                        Text("Continue with Google"),
                      ],
                    ),
                  ),
                  SizedBox(height: h * 0.018),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text("Don’t have an account? "),
                      GestureDetector(
                        onTap: () {
                          // Navigate to Signup
                        },
                        child: Text(
                          "Join Now",
                          style: TextStyle(
                            color: const Color(0xFF57C773),
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: h * 0.10),
                ],
              ),
            ),

            // Terms & Policy at Bottom
            Positioned(
              bottom: h * 0.03,
              left: 0,
              right: 0,
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: w * 0.06),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      "By signing up or logging in, I accept the app’s",
                      style: TextStyle(
                        fontWeight: FontWeight.w400,
                        fontSize: w * 0.03,
                        color: Colors.black87,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    SizedBox(height: h * 0.006),
                    Text.rich(
                      TextSpan(
                        children: [
                          TextSpan(
                            text: "Terms of Service",
                            style: TextStyle(color: Color(0xFF57C773)),
                          ),
                          TextSpan(text: " and "),
                          TextSpan(
                            text: "Privacy Policy",
                            style: TextStyle(color: Color(0xFF57C773)),
                          ),
                        ],
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
