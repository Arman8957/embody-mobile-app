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
    final w = MediaQuery.of(context).size.width;
    final h = MediaQuery.of(context).size.height;

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: w * 0.06),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: h * 0.015),
              IconButton(
                onPressed: () => Get.back(),
                icon: const Icon(Icons.arrow_back),
              ),
              SizedBox(height: h * 0.02),
              Text(
                "Reset your password",
                style: TextStyle(
                  fontSize: w * 0.06,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: h * 0.01),
              Text(
                "Please create a new password to get started",
                style: TextStyle(fontSize: w * 0.04, color: Colors.black54),
              ),
              SizedBox(height: h * 0.04),

              // Label + Password Field
              Text(
                "Password",
                style: TextStyle(
                  fontSize: w * 0.04,
                  fontWeight: FontWeight.w500,
                ),
              ),
              SizedBox(height: h * 0.008),
              _buildPasswordField(
                passwordController,
                isVisible: passwordVisible,
                toggleVisibility: () {
                  setState(() {
                    passwordVisible = !passwordVisible;
                  });
                },
              ),
              SizedBox(height: h * 0.012),

              // Strength bar
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    "Strong",
                    style: TextStyle(color: Color(0xFF57C773)),
                  ),
                  Row(
                    children: [
                      _buildStrengthBar(passwordStrength >= 1, w),
                      _buildStrengthBar(passwordStrength >= 2, w),
                      _buildStrengthBar(passwordStrength >= 3, w),
                    ],
                  ),
                ],
              ),

              SizedBox(height: h * 0.03),

              // Label + Confirm Password Field
              Text(
                "Confirm Password",
                style: TextStyle(
                  fontSize: w * 0.04,
                  fontWeight: FontWeight.w500,
                ),
              ),
              SizedBox(height: h * 0.008),
              _buildConfirmField(
                confirmController,
                isVisible: confirmVisible,
                toggleVisibility: () {
                  setState(() {
                    confirmVisible = !confirmVisible;
                  });
                },
              ),

              SizedBox(height: h * 0.035),

              // Reset Button
              SizedBox(
                width: double.infinity,
                height: h * 0.065,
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
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  child: Text(
                    "Reset password",
                    style: TextStyle(fontSize: w * 0.045, color: Colors.white),
                  ),
                ),
              ),
              SizedBox(height: h * 0.04),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildPasswordField(
    TextEditingController controller, {
    required bool isVisible,
    required VoidCallback toggleVisibility,
  }) {
    return TextField(
      controller: controller,
      obscureText: !isVisible,
      onChanged: (_) => setState(() {}),
      decoration: InputDecoration(
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 15,
          vertical: 18,
        ),
        suffixIcon: IconButton(
          icon: Icon(isVisible ? Icons.visibility : Icons.visibility_off),
          onPressed: toggleVisibility,
        ),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
      ),
    );
  }

  Widget _buildConfirmField(
    TextEditingController controller, {
    required bool isVisible,
    required VoidCallback toggleVisibility,
  }) {
    return TextField(
      controller: controller,
      obscureText: !isVisible,
      decoration: InputDecoration(
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 15,
          vertical: 18,
        ),
        suffixIcon: IconButton(
          icon: Icon(isVisible ? Icons.visibility : Icons.visibility_off),
          onPressed: toggleVisibility,
        ),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
      ),
    );
  }

  Widget _buildStrengthBar(bool filled, double width) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 2),
      width: width * 0.07,
      height: 6,
      decoration: BoxDecoration(
        color: filled ? const Color(0xFF57C773) : Colors.grey[300],
        borderRadius: BorderRadius.circular(5),
      ),
    );
  }
}
