import 'package:flutter/material.dart';
import 'package:michaelcurranmc/features/screen/wellcome_page.dart';

class AppColors {
  AppColors._();
  static const Color logoBg = Color(0xFF57C773);
}

class SplashoScreen extends StatefulWidget {
  const SplashoScreen({super.key});

  @override
  State<SplashoScreen> createState() => _SplashoScreenState();
}

class _SplashoScreenState extends State<SplashoScreen> {
  @override
  void initState() {
    super.initState();

    Future.delayed(const Duration(seconds: 3), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const LoginScreen()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          Positioned(top: -220, left: -20, child: CircleBlurEffect()),
          Positioned(bottom: -220, right: -30, child: CircleBlurEffect()),
          Center(child: SplashContent()),
        ],
      ),
    );
  }
}

class CircleBlurEffect extends StatelessWidget {
  const CircleBlurEffect({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 300,
      width: 300,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        boxShadow: [
          BoxShadow(
            color: AppColors.logoBg.withOpacity(0.9),
            blurRadius: 100,
            spreadRadius: 60,
          ),
        ],
      ),
    );
  }
}

class SplashContent extends StatelessWidget {
  const SplashContent({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Image.asset(
          'assets/icons/Title.png',
          height: 150,
          width: 150,
          fit: BoxFit.contain,
          errorBuilder: (context, error, stackTrace) {
            return const Icon(Icons.error, size: 50, color: Colors.red);
          },
        ),
      ],
    );
  }
}
