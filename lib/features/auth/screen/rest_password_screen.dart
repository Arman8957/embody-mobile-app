import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ResetPasswordScreen extends StatefulWidget {
  const ResetPasswordScreen({super.key});

  @override
  State<ResetPasswordScreen> createState() => _ResetPasswordScreenState();
}

class _ResetPasswordScreenState extends State<ResetPasswordScreen> {
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController confirmController = TextEditingController();

  bool passwordVisible = false;
  bool confirmVisible = false;

  int get passwordStrength {
    final length = passwordController.text.length;
    if (length >= 8) return 3;
    if (length >= 6) return 2;
    if (length >= 4) return 1;
    return 0;
  }

  void _showSuccessPage() {
    Get.toNamed('/success-screen');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final w = constraints.maxWidth;
            final h = constraints.maxHeight;

            return SingleChildScrollView(
              padding: EdgeInsets.symmetric(horizontal: w * 0.06), // Responsive horizontal padding
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: h * 0.02),
                  GestureDetector(
                    onTap: () {
                      Get.back();
                    },
                    child: const Icon(Icons.arrow_back),
                  ),
                  SizedBox(height: h * 0.035),

                  // Title
                  Text(
                    "Reset your password",
                    style: TextStyle(
                      fontFamily: 'Manrope',
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),

                  // Subtitle
                  Text(
                    "Please create a new password to get started",
                    style: TextStyle(
                      fontFamily: 'Manrope',
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                      color: Colors.black54,
                    ),
                  ),
                  const SizedBox(height: 32),

                  // Password Label
                  Text(
                    "Password",
                    style: TextStyle(
                      fontFamily: 'Manrope',
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(height: 8),

                  _buildPasswordField(
                    w, // Pass width for responsiveness
                    passwordController,
                    isVisible: passwordVisible,
                    toggleVisibility: () {
                      setState(() {
                        passwordVisible = !passwordVisible;
                      });
                    },
                  ),
                  const SizedBox(height: 12),

                  // Password Strength
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        "Strong",
                        style: TextStyle(
                          fontFamily: 'Manrope',
                          color: Color(0xFF57C773),
                          fontSize: 14,
                        ),
                      ),
                      Row(
                        children: [
                          _buildStrengthBar(passwordStrength >= 1),
                          _buildStrengthBar(passwordStrength >= 2),
                          _buildStrengthBar(passwordStrength >= 3),
                        ],
                      ),
                    ],
                  ),

                  const SizedBox(height: 28),

                  // Confirm Password Label
                  Text(
                    "Confirm Password",
                    style: TextStyle(
                      fontFamily: 'Manrope',
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(height: 8),

                  _buildPasswordField(
                    w, // Pass width for responsiveness
                    confirmController,
                    isVisible: confirmVisible,
                    toggleVisibility: () {
                      setState(() {
                        confirmVisible = !confirmVisible;
                      });
                    },
                  ),

                  const SizedBox(height: 32),

                  // Reset Button
                  SizedBox(
                    width: w, // Use full width
                    height: 48,
                    child: ElevatedButton(
                      onPressed: () {
                        if (passwordController.text == confirmController.text &&
                            passwordStrength == 3) {
                          _showSuccessPage();
                        } else {
                          Get.snackbar(
                            "Error",
                            "Passwords do not match or are too weak",
                            backgroundColor: Colors.red,
                            colorText: Colors.white,
                          );
                        }
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF57C773),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: const Text(
                        "Reset password",
                        style: TextStyle(
                          fontFamily: 'Manrope',
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),

                  SizedBox(height: h * 0.04),
                ],
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildPasswordField(
      double width, // Added width parameter
      TextEditingController controller, {
        required bool isVisible,
        required VoidCallback toggleVisibility,
      }) {
    return Container(
      width: width, // Use the provided width
      height: 48,
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: const Color(0xFF9DA4AE)),
        borderRadius: BorderRadius.circular(12),
      ),
      child: TextField(
        controller: controller,
        obscureText: !isVisible,
        onChanged: (_) => setState(() {}),
        style: const TextStyle(
          fontFamily: 'Manrope',
          fontSize: 14,
        ),
        decoration: InputDecoration(
          contentPadding:
          const EdgeInsets.symmetric(horizontal: 15, vertical: 14),
          border: InputBorder.none,
          suffixIcon: IconButton(
            icon: Icon(isVisible ? Icons.visibility : Icons.visibility_off),
            onPressed: toggleVisibility,
          ),
        ),
      ),
    );
  }

  Widget _buildStrengthBar(bool filled) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 2),
      width: 24,
      height: 6,
      decoration: BoxDecoration(
        color: filled ? const Color(0xFF57C773) : Colors.grey[300],
        borderRadius: BorderRadius.circular(4),
      ),
    );
  }
}