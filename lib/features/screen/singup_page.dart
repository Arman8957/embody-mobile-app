import 'package:flutter/material.dart';
import 'package:michaelcurranmc/core/common/styles/global_text_style.dart';
import 'otp_screen.dart';

class RegistrationScreen extends StatefulWidget {
  const RegistrationScreen({super.key});

  @override
  State<RegistrationScreen> createState() => _RegistrationScreenState();
}

class _RegistrationScreenState extends State<RegistrationScreen> {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmController = TextEditingController();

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
    final email = _emailController.text.trim();
    final pass = _passwordController.text;
    final confirm = _confirmController.text;

    if (email.isEmpty || pass.isEmpty || confirm.isEmpty) {
      _showError("Please fill all fields.");
      return;
    }

    if (pass != confirm) {
      _showError("Passwords do not match.");
      return;
    }

    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const OTPScreen()),
    );
  }

  void _showError(String message) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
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
    final w = MediaQuery.of(context).size.width;
    final h = MediaQuery.of(context).size.height;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: BackButton(color: Colors.black),
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: w * 0.06),
        child: SingleChildScrollView(
          child: Column(
            children: [
              SizedBox(height: h * 0.02),
              Center(
                child: Image.asset('assets/icons/logo1.png', height: h * 0.08),
              ),
              SizedBox(height: h * 0.015),
              Text(
                "Create An Account",
                style: getTextStyle(
                  fontSize: w * 0.07,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: h * 0.03),

              _buildTextField("Email", _emailController, false),
              SizedBox(height: h * 0.02),

              _buildPasswordField(
                "Password",
                _passwordController,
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
                    style: TextStyle(
                      color: const Color(0xFF57C773),
                      fontSize: w * 0.035,
                    ),
                  ),
                  SizedBox(width: w * 0.4, child: _buildStrengthBox()),
                ],
              ),

              SizedBox(height: h * 0.02),

              _buildPasswordField(
                "Confirm Password",
                _confirmController,
                _obscureConfirm,
                () => setState(() => _obscureConfirm = !_obscureConfirm),
              ),
              SizedBox(height: h * 0.03),

              ElevatedButton(
                onPressed: _validateAndGoToOTP,
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF57C773),
                  minimumSize: Size(double.infinity, h * 0.065),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: Text(
                  "Register",
                  style: TextStyle(
                    fontSize: w * 0.045,
                    color: Colors.white,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),

              SizedBox(height: h * 0.02),

              Row(
                children: [
                  const Expanded(child: Divider(color: Colors.black)),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 8.0),
                    child: Text("or", style: TextStyle(color: Colors.black)),
                  ),
                  const Expanded(child: Divider(color: Colors.black)),
                ],
              ),
              SizedBox(height: h * 0.02),

              OutlinedButton.icon(
                onPressed: () {},
                icon: Image.asset('assets/icons/google_icon.png', height: 24),
                label: Text(
                  "Continue with Google",
                  style: TextStyle(fontSize: w * 0.045),
                ),
                style: OutlinedButton.styleFrom(
                  foregroundColor: Colors.black,
                  side: const BorderSide(color: Color(0xFF57C773)),
                  minimumSize: Size(double.infinity, h * 0.065),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
              SizedBox(height: h * 0.025),

              // Already have account
              RichText(
                text: TextSpan(
                  text: "Already have an account? ",
                  style: TextStyle(color: Colors.black, fontSize: w * 0.04),
                  children: [
                    TextSpan(
                      text: "Sign In",
                      style: TextStyle(
                        color: Colors.green,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: h * 0.015),

              // Terms and Privacy Policy
              RichText(
                textAlign: TextAlign.center,
                text: TextSpan(
                  style: TextStyle(color: Colors.black, fontSize: w * 0.035),
                  children: [
                    const TextSpan(
                      text: "By signing up or logging in, I accept the ",
                    ),
                    const TextSpan(
                      text: "SwapSpot's ",
                      style: TextStyle(color: Colors.black),
                    ),
                    TextSpan(
                      text: "Terms of Service",
                      style: const TextStyle(color: Colors.green),
                    ),
                    const TextSpan(text: " and "),
                    TextSpan(
                      text: "Privacy Policy",
                      style: const TextStyle(color: Colors.green),
                    ),
                  ],
                ),
              ),
              SizedBox(height: h * 0.04),
            ],
          ),
        ),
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
      decoration: InputDecoration(
        labelText: label,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
      ),
    );
  }

  Widget _buildPasswordField(
    String label,
    TextEditingController controller,
    bool obscure,
    VoidCallback toggle, [
    Function(String)? onChanged,
  ]) {
    return TextField(
      controller: controller,
      obscureText: obscure,
      onChanged: onChanged,
      decoration: InputDecoration(
        labelText: label,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
        suffixIcon: IconButton(
          icon: Icon(obscure ? Icons.visibility_off : Icons.visibility),
          onPressed: toggle,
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
