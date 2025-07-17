import 'package:flutter/material.dart';
import 'package:michaelcurranmc/core/common/styles/global_text_style.dart';

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    final w = MediaQuery.of(context).size.width;
    final h = MediaQuery.of(context).size.height;

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(
            horizontal: w * 0.06,
            vertical: h * 0.025,
          ),
          child: IntrinsicHeight(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                SizedBox(height: h * 0.01),
                Align(
                  alignment: Alignment.centerLeft,
                  child: IconButton(
                    icon: Icon(Icons.arrow_back),
                    iconSize: w * 0.07,
                    onPressed: () {
                      Navigator.pop(context);
                    },
                  ),
                ),
                SizedBox(height: h * 0.015),

                Image.asset('assets/icons/logo1.png', height: h * 0.09),
                SizedBox(height: h * 0.03),

                Text(
                  "Log In to Embody",
                  style: getTextStyle(
                    fontSize: w * 0.06,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: h * 0.035),

                //  Email Label
                Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    "Email",
                    style: getTextStyle(
                      fontSize: w * 0.04,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
                SizedBox(height: h * 0.008),

                //  Email Field
                TextField(
                  keyboardType: TextInputType.emailAddress,
                  decoration: InputDecoration(
                    hintText: 'your.email@example.com',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                ),
                SizedBox(height: h * 0.025),

                // Password Label
                Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    "Password",
                    style: getTextStyle(
                      fontSize: w * 0.04,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
                SizedBox(height: h * 0.008),

                //  Password Field
                TextField(
                  obscureText: true,
                  decoration: InputDecoration(
                    hintText: 'Enter your password',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                ),
                SizedBox(height: h * 0.015),

                //  Forgot Password
                Align(
                  alignment: Alignment.centerRight,
                  child: TextButton(
                    onPressed: () {},
                    child: Text("Forgot Password?", style: getTextStyle()),
                  ),
                ),

                //  Login Button
                ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF57C773),
                    foregroundColor: Colors.white,
                    minimumSize: Size(double.infinity, h * 0.065),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  child: Text(
                    "Login",
                    style: getTextStyle(fontSize: w * 0.045),
                  ),
                ),
                SizedBox(height: h * 0.025),

                // ➖ OR Divider
                Row(
                  children: [
                    Expanded(
                      child: Divider(color: Colors.black54, thickness: 1),
                    ),
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 10),
                      child: Text(
                        "or",
                        style: getTextStyle(
                          fontSize: w * 0.04,
                          color: Colors.black87,
                        ),
                      ),
                    ),
                    Expanded(
                      child: Divider(color: Colors.black54, thickness: 1),
                    ),
                  ],
                ),
                SizedBox(height: h * 0.025),
                OutlinedButton(
                  onPressed: () {},
                  style: OutlinedButton.styleFrom(
                    side: BorderSide(color: Color(0xFF57C773)),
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
                SizedBox(height: h * 0.02),

                // 🧑‍💻 Join Now
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text("Don’t have an account? "),
                    GestureDetector(
                      onTap: () {},
                      child: Text(
                        "Join Now",
                        style: getTextStyle(
                          color: Color(0xFF57C773),
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),

                const Spacer(),

                // Terms & Privacy
                Padding(
                  padding: EdgeInsets.only(top: h * 0.03),
                  child: Text.rich(
                    TextSpan(
                      text: "By signing up or logging in, I accept the app’s\n",
                      style: getTextStyle(
                        fontWeight: FontWeight.w400,
                        fontSize: w * 0.03,
                        color: Colors.black87,
                      ),
                      children: [
                        TextSpan(
                          text: "Terms of Service",
                          style: getTextStyle(color: Color(0xFF57C773)),
                        ),
                        TextSpan(text: " and "),
                        TextSpan(
                          text: "Privacy Policy",
                          style: getTextStyle(color: Color(0xFF57C773)),
                        ),
                      ],
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
                SizedBox(height: h * 0.02),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
