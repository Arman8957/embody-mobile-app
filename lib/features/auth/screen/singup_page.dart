import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:michaelcurranmc/core/common/styles/global_text_style.dart';
import 'package:michaelcurranmc/features/auth/controller/Authentication_controller.dart';
import 'package:michaelcurranmc/routes/app_routes.dart';
import 'mail_otp.dart';
import 'package:flutter/gestures.dart';
import 'package:michaelcurranmc/features/auth/screen/login_page.dart';

class SingupPage extends StatefulWidget {
  const SingupPage({super.key});

  @override
  State<SingupPage> createState() => _SingupPageState();
}

class _SingupPageState extends State<SingupPage> {
  // final _emailController = TextEditingController();
  // final _passwordController = TextEditingController();
  // final _confirmController = TextEditingController();

  final Authcontroller authController = Get.put(Authcontroller());

  bool _obscurePassword = true;
  bool _obscureConfirm = true;
  int _strength = 0;

  void _checkStrength(String pass) {
    int strength = 0;
    if (pass.length >= 8) {
      strength = 3;
    } else if (pass.length >= 6) {
      strength = 2;
    } else if (pass.isNotEmpty) {
      strength = 1;
    }
    setState(() => _strength = strength);
  }

  void _validateAndGoToOTP() {
    final email = authController.emailController.text.trim();
    final pass = authController.passwordController.text;
    authController.confirmController.text;

    if (email.isEmpty ||
        pass.isEmpty ||
        authController.confirmController.text.isEmpty) {
      _showError("Please fill all fields.");
      return;
    }

    if (pass != authController.confirmController.text) {
      _showError("Passwords do not match.");
      return;
    }

    Navigator.push(context, MaterialPageRoute(builder: (_) => OTPScreen()));
  }

  void _showError(String message) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        backgroundColor: const Color(0xFFF6FCF8),
        title: const Text("Error"),
        content: Text(message),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("OK"),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: const BackButton(color: Colors.black),
      ),
      body: LayoutBuilder(
        builder: (context, constraints) {
          final w = constraints.maxWidth;
          final h = constraints.maxHeight;

          return SingleChildScrollView(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: w * 0.06),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  SizedBox(height: h * 0.02),
                  Image.asset('assets/icons/logo1.png', width: 56, height: 56),
                  SizedBox(height: h * 0.015),
                  Text(
                    "Create An Account",
                    style: getTextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: h * 0.03),
                  _buildTextField(
                    "Email",
                    authController.emailController,
                    false,
                  ),
                  SizedBox(height: h * 0.02),
                  _buildPasswordField(
                    "Password",
                    authController.passwordController,
                    _obscurePassword,
                    () => setState(() => _obscurePassword = !_obscurePassword),
                    _checkStrength,
                  ),
                  SizedBox(height: h * 0.01),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "Strong",
                        style: getTextStyle(
                          color: const Color(0xFF57C773),
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      SizedBox(width: w * 0.4, child: _buildStrengthBox()),
                    ],
                  ),
                  SizedBox(height: h * 0.02),



                  Container(
                    height: 120,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: Colors.grey, // Set the border color
                        width: 1.0, // Set the border width
                      ),
                    ),
                  ),



                  _buildPasswordField(
                    "Confirm Password",
                    authController.confirmController,
                    _obscureConfirm,
                    () => setState(() => _obscureConfirm = !_obscureConfirm),
                    null,
                  ),
                  SizedBox(height: h * 0.03),
                  Obx(
                    () => (authController.isloading.value)
                        ? Center(child: CircularProgressIndicator())
                        : ElevatedButton(
                            onPressed: () {
                              //sign up function

                              authController.signup();
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color(0xFF57C773),
                              minimumSize: Size(w, 48),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                            ),
                            child: Text(
                              "Register",
                              style: getTextStyle(
                                fontSize: 16,
                                color: Colors.white,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                  ),
                  SizedBox(height: h * 0.02),
                  Row(
                    children: [
                      const Expanded(child: Divider(color: Colors.black)),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 8.0),
                        child: Text(
                          "or",
                          style: getTextStyle(color: Colors.black),
                        ),
                      ),
                      const Expanded(child: Divider(color: Colors.black)),
                    ],
                  ),
                  SizedBox(height: h * 0.04),
                  OutlinedButton.icon(
                    onPressed: () {},
                    icon: Image.asset(
                      'assets/icons/google_icon.png',
                      height: 24,
                    ),
                    label: Text(
                      "Continue with Google",
                      style: getTextStyle(fontSize: 14),
                    ),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: Colors.black,
                      side: const BorderSide(color: Color(0xFF57C773)),
                      minimumSize: Size(w, 48),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                  ),
                  SizedBox(height: h * 0.05),
                  RichText(
                    text: TextSpan(
                      text: "Already have an account? ",
                      style: getTextStyle(
                        color: Colors.black,
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                      ),
                      children: [
                        TextSpan(
                          text: "Sign In",
                          style: getTextStyle(
                            color: Colors.green,
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                          ),
                          recognizer: TapGestureRecognizer()
                            ..onTap = () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) => const LoginPage(),
                                ),
                              );
                            },
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: h * 0.03),
                  Text(
                    "By signing up or logging in, I accept the app’s",
                    style: getTextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                      color: Colors.black,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(height: h * 0.015),
                  RichText(
                    textAlign: TextAlign.center,
                    text: TextSpan(
                      style: getTextStyle(
                        color: Colors.black,
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                      ),
                      children: [
                        TextSpan(
                          text: "Terms of Service",
                          style: getTextStyle(
                            color: Colors.green,
                            fontSize: 12,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        const TextSpan(text: " and "),
                        TextSpan(
                          text: "Privacy Policy",
                          style: getTextStyle(
                            color: Colors.green,
                            fontSize: 12,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: h * 0.05),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildTextField(
    String label,
    TextEditingController controller,
    bool obscure,
  ) {
    return TextField(
      controller: controller,
      obscureText: obscure,
      style: getTextStyle(),
      decoration: InputDecoration(
        labelText: label,
        labelStyle: getTextStyle(fontSize: 14),
        filled: true,
        fillColor: Colors.white,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Color(0xFF9DA4AE), width: 1),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Color(0xFF9DA4AE), width: 1),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Color(0xFF9DA4AE), width: 1),
        ),
      ),
    );
  }

  Widget _buildPasswordField(
    String label,
    TextEditingController controller,
    bool obscure,
    VoidCallback toggle,
    Function(String)? onChanged,
  ) {
    return TextField(
      controller: controller,
      obscureText: obscure,
      onChanged: onChanged,
      style: getTextStyle(),
      decoration: InputDecoration(
        labelText: label,
        labelStyle: getTextStyle(fontSize: 14),
        filled: true,
        fillColor: Colors.white,
        suffixIcon: IconButton(
          icon: Icon(
            obscure ? Icons.visibility_off : Icons.visibility,
            color: Colors.grey,
          ),
          onPressed: toggle,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Color(0xFF9DA4AE), width: 1),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Color(0xFF9DA4AE), width: 1),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Color(0xFF9DA4AE), width: 1),
        ),
      ),
    );
  }

  Widget _buildStrengthBox() {
    return Row(
      children: List.generate(3, (i) {
        return Expanded(
          child: Container(
            height: 6,
            margin: const EdgeInsets.symmetric(horizontal: 2),
            decoration: BoxDecoration(
              color: i < _strength
                  ? const Color(0xFF57C773)
                  : Colors.grey.shade300,
              borderRadius: BorderRadius.circular(4),
            ),
          ),
        );
      }),
    );
  }
}
