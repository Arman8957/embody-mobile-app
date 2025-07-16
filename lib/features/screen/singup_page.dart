import 'package:flutter/material.dart';

class RegistrationScreen extends StatefulWidget {
  const RegistrationScreen({super.key});

  @override
  State<RegistrationScreen> createState() => _RegistrationScreenState();
}

class _RegistrationScreenState extends State<RegistrationScreen> {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final screenWidth = size.width;
    final screenHeight = size.height;
    final double padding = screenWidth * 0.05;

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: padding),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: screenHeight * 0.03),

              // 🔙 Back Button
              IconButton(
                icon: const Icon(Icons.arrow_back, color: Colors.black),
                onPressed: () {
                  Navigator.pop(context);
                },
              ),

              Center(
                child: Column(
                  children: [
                    const Icon(
                      Icons.fitness_center,
                      size: 60,
                      color: Color(0xFF57C773),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      "Create An Account",
                      style: TextStyle(
                        fontSize: screenWidth * 0.07,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 24),
              _buildTextField("Email", _emailController, false),
              const SizedBox(height: 16),
              _buildTextField("Password", _passwordController, true),
              const SizedBox(height: 8),

              Text("Strong", style: TextStyle(color: Color(0xFF57C773))),

              const SizedBox(height: 16),
              _buildTextField(
                "Confirm Password",
                _confirmPasswordController,
                true,
              ),
              const SizedBox(height: 24),

              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF57C773),
                  foregroundColor: Colors.white,
                  minimumSize: Size(double.infinity, screenHeight * 0.07),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                onPressed: () {},
                child: Text(
                  "Register",
                  style: TextStyle(fontSize: screenWidth * 0.045),
                ),
              ),

              const SizedBox(height: 16),
              Center(
                child: Text(
                  "Or",
                  style: TextStyle(fontSize: screenWidth * 0.04),
                ),
              ),
              const SizedBox(height: 16),

              // ✅ Google Button with proper icon
              OutlinedButton.icon(
                icon: Image.asset(
                  'assets/icons/google_icon.png',
                  height: 24,
                  width: 24,
                ),
                label: Text(
                  "Continue with Google",
                  style: TextStyle(fontSize: screenWidth * 0.045),
                ),
                style: OutlinedButton.styleFrom(
                  foregroundColor: Colors.black,
                  side: const BorderSide(color: Color(0xFF57C773)),
                  minimumSize: Size(double.infinity, screenHeight * 0.07),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                onPressed: () {},
              ),

              // 🔗 Sign In Text
              Center(
                child: TextButton(
                  onPressed: () {},
                  child: RichText(
                    text: TextSpan(
                      text: "Already have an account? ",
                      style: TextStyle(
                        fontSize: screenWidth * 0.04,
                        color: Colors.black,
                      ),
                      children: [
                        TextSpan(
                          text: "Sign In",
                          style: TextStyle(
                            color: Color(0xFF57C773),
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 16),

              // 📄 Terms of Service & Privacy Policy
              Center(
                child: RichText(
                  textAlign: TextAlign.center,
                  text: TextSpan(
                    style: TextStyle(
                      fontSize: screenWidth * 0.035,
                      color: Colors.black,
                    ),
                    children: [
                      const TextSpan(
                        text: "By signing up or logging in, I accept the ",
                      ),
                      TextSpan(
                        text: "SwapSpot's Terms of Service",
                        style: const TextStyle(color: Color(0xFF57C773)),
                      ),
                      const TextSpan(text: " and "),
                      TextSpan(
                        text: "Privacy Policy",
                        style: const TextStyle(color: Color(0xFF57C773)),
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 24),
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
        suffixIcon: obscure ? const Icon(Icons.visibility_off) : null,
      ),
    );
  }
}
