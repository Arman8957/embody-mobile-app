import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:loading_indicator/loading_indicator.dart';
import 'package:michaelcurranmc/core/utils/constants/colors.dart';
import 'package:michaelcurranmc/features/auth/controller/Authentication_controller.dart';

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    final Authcontroller authcontroller = Get.put(Authcontroller());
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final w = constraints.maxWidth;
            final h = constraints.maxHeight;

            return SingleChildScrollView(
              padding: EdgeInsets.symmetric(horizontal: w * 0.06),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Align(
                    alignment: Alignment.topLeft,
                    child: Transform.translate(
                      offset: const Offset(-20, 0), // Move 8 pixels to the left
                      child: const BackButton(),
                    ),
                  ),
                  SizedBox(height: h * 0.02),
                  Image.asset('assets/icons/logo1.png', height: h * 0.09),
                  SizedBox(height: h * 0.03),
                  Text(
                    "Log In to Embody",
                    style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      fontFamily: 'Manrope',
                    ),
                  ),
                  SizedBox(height: h * 0.04),
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      "Email",
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                        fontFamily: 'Manrope',
                      ),
                    ),
                  ),
                  SizedBox(height: h * 0.008),
                  SizedBox(
                    width: w,
                    height: 48,
                    child: TextField(
                      controller: authcontroller.emailController,
                      keyboardType: TextInputType.emailAddress,
                      decoration: InputDecoration(
                        focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                          borderSide: const BorderSide(
                            
                            color: AppColors.greenbutton,
                          ),
                        ),
                           
                        hintText: 'your.email@example.com',
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 16,
                        ),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: h * 0.02),
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      "Password",
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                        fontFamily: 'Manrope',
                      ),
                    ),
                  ),
                  SizedBox(height: h * 0.008),
                  SizedBox(
                    width: w,
                    height: 48,
                    child: TextField(
                      
                      controller: authcontroller.passwordController,
                      obscureText: true,
                      decoration: InputDecoration(
                        focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                          borderSide: const BorderSide(
                            
                            color: AppColors.greenbutton,
                          ),
                        ),
                        hintText: 'Enter your password',
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 16,
                        ),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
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
                          fontSize: 12,
                          fontWeight: FontWeight.w500,
                          fontFamily: 'Manrope',
                          color: const Color(0xFF57C773),
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: h * 0.005),
                  Obx(
                    () => authcontroller.isloading.value
                        ? Center(
                            child: Container(
                              width: 40,
                              height: 40,
                              child: LoadingIndicator(
                                indicatorType: Indicator.ballPulseSync,

                                colors:  [AppColors.greenbutton],
                                strokeWidth: 2,
                                backgroundColor: Colors.transparent,
                              ),
                            ),
                          )
                        : SizedBox(
                            width: w,
                            height: 48,
                            child: ElevatedButton(
                              onPressed: () {
                                authcontroller.login();
                              },

                              style: ElevatedButton.styleFrom(
                                backgroundColor: const Color(0xFF57C773),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(10),
                                ),
                              ),
                              child: const Text(
                                "Login",
                                style: TextStyle(
                                  fontSize: 16,
                                  fontFamily: 'Manrope',
                                  color: Colors.white,
                                ),
                              ),
                            ),
                          ),
                  ),
                  SizedBox(height: h * 0.03),
                  Row(
                    children: const [
                      Expanded(child: Divider()),
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 10),
                        child: Text("or", style: TextStyle(fontSize: 14)),
                      ),
                      Expanded(child: Divider()),
                    ],
                  ),
                  SizedBox(height: h * 0.03),
                  SizedBox(
                    width: w,
                    height: 48,
                    child: OutlinedButton(
                      onPressed: () {},
                      style: OutlinedButton.styleFrom(
                        side: const BorderSide(color: Color(0xFF57C773)),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Image.asset(
                            'assets/icons/google_icon.png',
                            height: 24,
                          ),
                          const SizedBox(width: 10),
                          Text(
                            "Continue with Google",
                            style: TextStyle(
                              color: const Color(0xFF09140B),
                              fontFamily: 'Manrope',
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(height: h * 0.02),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Text("Don’t have an account?"),
                      TextButton(
                        onPressed: () => Get.toNamed('/signup'),
                        child: Text(
                          "Join Now",
                          style: TextStyle(
                            color: const Color(0xFF57C773),
                            fontWeight: FontWeight.w600,
                            fontFamily: 'Manrope',
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: h * 0.02),
                  Text.rich(
                    TextSpan(
                      style: TextStyle(fontSize: 12, fontFamily: 'Manrope'),
                      children: [
                        const TextSpan(
                          text:
                              "By signing up or logging in, I accept the app’s ",
                        ),
                        TextSpan(
                          text: "Terms of Service",
                          style: const TextStyle(color: Color(0xFF57C773)),
                        ),
                        const TextSpan(text: " and "),
                        TextSpan(
                          text: "Privacy Policy",
                          style: const TextStyle(color: Color(0xFF57C773)),
                        ),
                      ],
                    ),
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(height: h * 0.03),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
