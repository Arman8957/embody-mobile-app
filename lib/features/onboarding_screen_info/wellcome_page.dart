import 'dart:async';
import 'package:flutter/material.dart';
import 'package:michaelcurranmc/features/auth/screen/login_page.dart';
import 'package:michaelcurranmc/features/auth/screen/singup_page.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final PageController _pageController = PageController();
  late Timer _timer;
  int _currentPage = 0;

  final List<String> _images = [
    'assets/images/image1.png',
    'assets/images/gymimage.png',
    'assets/images/gympost.jpg',
    'assets/images/image1.png',
  ];

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(const Duration(seconds: 3), (timer) {
      setState(() {
        _currentPage = (_currentPage + 1) % _images.length;
        _pageController.animateToPage(
          _currentPage,
          duration: const Duration(milliseconds: 500),
          curve: Curves.easeInOut,
        );
      });
    });
  }


  @override
  void dispose() {
    _timer.cancel();
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final w = MediaQuery.of(context).size.width;
    final h = MediaQuery.of(context).size.height;

    return Scaffold(
      backgroundColor: const Color(0xFFF6FCF8),
      body: SafeArea(
        child: Column(
          children: [
            SizedBox(
              height: h * 0.5,
              child: PageView.builder(
                controller: _pageController,
                itemCount: _images.length,
                itemBuilder: (context, index) {
                  return Image.asset(
                    _images[index],
                    fit: BoxFit.cover,
                    width: double.infinity,
                  );
                },
              ),
            ),

            SizedBox(height: h * 0.01),

            SizedBox(
              width: 343, // Set the desired width for this section
              height: 62,  // Set the desired height for this section
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center, // Vertically center content within the SizedBox
                mainAxisSize: MainAxisSize.min, // Allow the column to take minimum space required by children
                children: [
                  Text(
                    "Your active life in one place",
                    textAlign: TextAlign.center,
                    // Adjusted font size to fit within the fixed height, likely wrapping to two lines
                    style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold , fontFamily: 'Manrope'),
                  ),
                  const SizedBox(height: 6), // Adjusted spacing to fit the total height
                  DotsIndicator(activeIndex: _currentPage, dotCount: _images.length),
                ],
              ),
            ),

            const Spacer(),

          Padding(
            padding: EdgeInsets.symmetric(horizontal: w * 0.06),
            child: Column(
              children: [
                SizedBox( // Wrap ElevatedButton in a SizedBox
                  width: 343, // Set fixed width
                  height: 48, // Set fixed height
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF57C773),
                      foregroundColor: Colors.white,
                      // minimumSize is not strictly necessary here if SizedBox wraps it
                      // minimumSize: const Size(double.infinity, 48), // Can still use if desired for internal padding/alignment
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => SingupPage()),
                      );
                    },
                    child: const Text(
                      "Join For Free",
                      style: TextStyle(
                          fontFamily: 'Manrope',
                          fontSize: 14,
                          fontWeight: FontWeight.bold
                      ), // Fixed font size
                    ),
                  ),
                ),
                const SizedBox(height: 12), // Keep a consistent spacing between buttons
                SizedBox( // Wrap OutlinedButton in a SizedBox
                  width: 343, // Set fixed width
                  height: 48, // Set fixed height
                  child: OutlinedButton(
                    style: OutlinedButton.styleFrom(
                      backgroundColor: Colors.white, // Set the background color to white
                      foregroundColor: Colors.black, // Keep foreground as black (text and icon color)
                      side: const BorderSide(color: Color(0xFF57C773)),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => const LoginPage()),
                      );
                    },
                    child: const Text(
                      "Login",
                      style: TextStyle(
                        fontFamily: 'Manrope',
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF57C773), // Text color remains as specified
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),

            const Spacer(),

            Padding(
              padding: EdgeInsets.only(bottom: h * 0.02),
              child: Text(
                "Embody",
                style: TextStyle(
                  fontFamily: 'Manrope', // Specify the Manrope font family
                  fontSize: 14, // Set the font size to 14
                  fontWeight: FontWeight.bold, // Set the font weight to bold
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class DotsIndicator extends StatelessWidget {
  final int activeIndex;
  final int dotCount;

  const DotsIndicator({
    super.key,
    required this.activeIndex,
    required this.dotCount,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(dotCount, (index) {
        final isActive = index == activeIndex;
        return AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          margin: const EdgeInsets.symmetric(horizontal: 4),
          width: isActive ? 12 : 8,
          height: isActive ? 12 : 8,
          decoration: BoxDecoration(
            color: isActive ? const Color(0xFF57C773) : Colors.grey.shade300,
            shape: BoxShape.circle,
          ),
        );
      }),
    );
  }
}
