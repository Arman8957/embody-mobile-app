import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:michaelcurranmc/features/onboarding_screen_info/info_tooltip_screen.dart';

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    final Size size = MediaQuery.of(context).size;
    final double w = size.width;
    final double h = size.height;

    // ✅ Login Page UI

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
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
                  icon: Icon(Icons.arrow_back, size: w * 0.07),
                  onPressed: () => Get.back(),
                ),
              ),
              SizedBox(height: h * 0.02),
              Image.asset('assets/icons/logo1.png', height: h * 0.09),
              SizedBox(height: h * 0.03),
              Text(
                "Log In to Embody",
                style: TextStyle(
                  fontSize: w * 0.06,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: h * 0.035),
              Align(
                alignment: Alignment.centerLeft,
                child: Text("Email", style: TextStyle(fontSize: w * 0.04)),
              ),
              SizedBox(height: h * 0.008),
              TextField(
                keyboardType: TextInputType.emailAddress,
                decoration: InputDecoration(
                  hintText: 'your.email@example.com',
                  contentPadding: EdgeInsets.symmetric(
                    horizontal: w * 0.04,
                    vertical: h * 0.018,
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),
              SizedBox(height: h * 0.025),
              Align(
                alignment: Alignment.centerLeft,
                child: Text("Password", style: TextStyle(fontSize: w * 0.04)),
              ),
              SizedBox(height: h * 0.008),
              TextField(
                obscureText: true,
                decoration: InputDecoration(
                  hintText: 'Enter your password',
                  contentPadding: EdgeInsets.symmetric(
                    horizontal: w * 0.04,
                    vertical: h * 0.018,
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
                  onPressed: () => Get.toNamed('/forgot-password'),
                  child: Text(
                    "Forgot Password?",
                    style: TextStyle(
                      fontSize: w * 0.035,
                      color: Color(0xFF57C773),
                    ),
                  ),
                ),
              ),
              SizedBox(height: h * 0.005),

              /// ✅ Login Button — Navigate to InfoTooltipScreen
              ElevatedButton(
                onPressed: () {
                  Get.toNamed('/info-tooltip');
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF57C773),
                  minimumSize: Size(w, h * 0.065),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                child: Text("Login", style: TextStyle(fontSize: w * 0.045)),
              ),

              SizedBox(height: h * 0.025),
              Row(
                children: [
                  Expanded(child: Divider()),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: w * 0.025),
                    child: Text("or", style: TextStyle(fontSize: w * 0.04)),
                  ),
                  Expanded(child: Divider()),
                ],
              ),
              SizedBox(height: h * 0.025),
              OutlinedButton(
                onPressed: () {},
                style: OutlinedButton.styleFrom(
                  side: const BorderSide(color: Color(0xFF57C773)),
                  minimumSize: Size(w, h * 0.065),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Image.asset(
                      'assets/icons/google_icon.png',
                      height: h * 0.03,
                    ),
                    SizedBox(width: w * 0.02),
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
                    onTap: () => Get.toNamed('/signup'),
                    child: Text(
                      "Join Now",
                      style: TextStyle(
                        color: Color(0xFF57C773),
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: h * 0.02),
              Text.rich(
                TextSpan(
                  children: [
                    TextSpan(
                      text: "By signing up or logging in, I accept the app’s ",
                    ),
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
                style: TextStyle(fontSize: w * 0.03),
              ),
              SizedBox(height: h * 0.03),
            ],
          ),
        ),
      ),
    );
  }
}
