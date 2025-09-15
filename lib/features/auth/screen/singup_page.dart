// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:loading_indicator/loading_indicator.dart';
import 'package:michaelcurranmc/core/common/styles/global_text_style.dart';
import 'package:michaelcurranmc/core/utils/constants/colors.dart';
import 'package:michaelcurranmc/features/auth/controller/Authentication_controller.dart';
import 'package:flutter/gestures.dart';
import 'package:michaelcurranmc/features/auth/screen/login_page.dart';

class SingupPage extends StatefulWidget {
  const SingupPage({super.key});

  @override
  State<SingupPage> createState() => _SingupPageState();
}

class _SingupPageState extends State<SingupPage> {
  final Authcontroller authController = Get.put(Authcontroller());
  bool _obscurePassword = true;
  bool _obscureConfirm = true;
  bool _has8Characters = false;
  bool _hasUppercase = false;
  bool _hasLowercase = false;
  bool _hasSymbol = false;
  int _strength = 0;
  bool _isUsernameValid = true; // Track username validity

  void _checkPassword(String pass) {
    setState(() {
      _has8Characters = pass.length >= 8;
      _hasUppercase = pass.contains(RegExp(r'[A-Z]'));
      _hasLowercase = pass.contains(RegExp(r'[a-z]'));
      _hasSymbol = pass.contains(RegExp(r'[!@#$%^&*(),.?":{}|<>]'));

      int strength = 0;
      if (_has8Characters) strength++;
      if (_hasUppercase) strength++;
      if (_hasLowercase) strength++;
      if (_hasSymbol) strength++;
      _strength = strength;
    });
  }

  void _checkUsername(String username) {
    setState(() {
      // Username must contain only lowercase letters (a-z), no spaces, numbers, or special characters
      _isUsernameValid = username.isNotEmpty && RegExp(r'^[a-z]+$').hasMatch(username);
    });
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
                    "Full Name",
                    authController.nameController,
                    false,
                  ),
                  SizedBox(height: h * 0.02),
                  _buildTextField(
                    "Username (Unique)",
                    authController.displayNameController,
                    false,
                    isUsername: true, // Indicate this is the username field
                    onChanged: _checkUsername, // Add validation callback
                  ),
                  if (!_isUsernameValid) // Show error message if username is invalid
                    Padding(
                      padding: const EdgeInsets.only(top: 8.0),
                      child: Text(
                        "",
                        style: getTextStyle(
                          color: Colors.red,
                          fontSize: 12,
                        ),
                      ),
                    ),
                  SizedBox(height: h * 0.02),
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
                    _checkPassword,
                  ),
                  _strength > 0 ? SizedBox(height: h * 0.01) : Container(),
                  _strength > 0
                      ? Row(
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
                            SizedBox(
                              width: w * 0.4,
                              child: _buildStrengthBox(),
                            ),
                          ],
                        )
                      : Container(),
                  _strength > 0 ? SizedBox(height: h * 0.02) : Container(),
                  _strength > 0 ? _buildPasswordValidationBox() : Container(),
                  SizedBox(height: h * 0.02),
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
                        ? Center(
                            child: SizedBox(
                              width: 40,
                              height: 40,
                              child: LoadingIndicator(
                                indicatorType: Indicator.ballPulseSync,
                                colors: [AppColors.greenbutton],
                                strokeWidth: 2,
                                backgroundColor: Colors.transparent,
                              ),
                            ),
                          )
                        : ElevatedButton(
                            onPressed: () {
                              // Validate username before signup
                              final username = authController.displayNameController.text;
                              if (username.isEmpty || !RegExp(r'^[a-z]+$').hasMatch(username)) {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(
                                    content: Text(
                                      "Please use only lowercase letters (a-z) with no spaces, numbers, or special characters",
                                    ),
                                  ),
                                );
                                return;
                              }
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
    bool obscure, {
    bool isUsername = false, // Add parameter to identify username field
    Function(String)? onChanged, // Add onChanged callback for validation
  }) {
    return TextField(
      controller: controller,
      obscureText: obscure,
      onChanged: isUsername ? onChanged : null, // Apply onChanged only for username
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
        errorText: isUsername && !_isUsernameValid
            ? "Please use only lowercase letters (a-z) with no spaces, numbers, or special characters"
            : null, // Show error text for invalid username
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
          icon: obscure
              ? SvgPicture.asset('assets/icons/eyes.svg', color: Colors.grey)
              : SvgPicture.asset('assets/icons/eyes.svg', color: Colors.black),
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

  Widget _buildPasswordValidationBox() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFFF0F8FF),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Your password must have at least:",
            style: getTextStyle(fontSize: 14, color: Colors.black87),
          ),
          const SizedBox(height: 12),
          _buildValidationRow("8 characters", _has8Characters),
          _buildValidationRow("1 upper case", _hasUppercase),
          _buildValidationRow("1 lower case", _hasLowercase),
          _buildValidationRow("1 symbol", _hasSymbol),
        ],
      ),
    );
  }

  Widget _buildValidationRow(String text, bool isValid) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Row(
        children: [
          Icon(
            isValid ? Icons.check_circle_outline : Icons.close,
            color: isValid ? Colors.green : Colors.red,
            size: 20,
          ),
          const SizedBox(width: 8),
          Text(text, style: getTextStyle(fontSize: 14, color: Colors.black54)),
        ],
      ),
    );
  }

  Widget _buildStrengthBox() {
    return Row(
      children: List.generate(4, (i) {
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