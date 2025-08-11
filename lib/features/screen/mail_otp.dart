import 'package:flutter/material.dart';
import 'dart:async';
import 'package:get/get.dart';

class OTPScreen extends StatefulWidget {
  const OTPScreen({super.key, required email});

  @override
  State<OTPScreen> createState() => _OTPScreenState();
}

class _OTPScreenState extends State<OTPScreen> {
  late int _secondsRemaining;
  Timer? _timer;

  final List<TextEditingController> _controllers = List.generate(
    6,
        (_) => TextEditingController(),
  );

  final List<FocusNode> _focusNodes = List.generate(6, (_) => FocusNode());

  @override
  void initState() {
    super.initState();
    _startCountdown();
  }

  void _startCountdown() {
    _secondsRemaining = 59;
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_secondsRemaining > 0) {
        setState(() => _secondsRemaining--);
      } else {
        timer.cancel();
      }
    });
  }

  bool get _isOtpComplete =>
      _controllers.every((controller) => controller.text.trim().length == 1);

  void _onChanged(String value, int index) {
    if (value.isNotEmpty && index < 5) {
      _focusNodes[index + 1].requestFocus();
    } else if (value.isEmpty && index > 0) {
      _focusNodes[index - 1].requestFocus();
    }
    setState(() {});
  }

  @override
  void dispose() {
    for (var c in _controllers) {
      c.dispose();
    }
    for (var f in _focusNodes) {
      f.dispose();
    }
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final w = MediaQuery.of(context).size.width;
    final h = MediaQuery.of(context).size.height;

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: w * 0.06),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 16),
              GestureDetector(
                onTap: () => Get.back(),
                child: const Icon(Icons.arrow_back, color: Colors.black),
              ),
              const Divider(color: Colors.grey),
              const SizedBox(height: 24),
              Text(
                "The confirmation code has been sent",
                style: TextStyle(
                  fontSize: w * 0.07,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 12),
              Text(
                "Click the link sent to email@example.com to confirm your account and be redirected to the login page.",
                style: TextStyle(fontSize: w * 0.045, color: Colors.grey[700]),
              ),

              const SizedBox(height: 24),

              // Timer
              Row(
                children: [
                  const Icon(Icons.access_time, color: Colors.blue),
                  const SizedBox(width: 8),
                  Text(
                    "00:${_secondsRemaining.toString().padLeft(2, '0')}",
                    style: TextStyle(
                      fontSize: w * 0.045,
                      color: _secondsRemaining > 0 ? Colors.blue : Colors.grey,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 28),

              // Resend + Continue Buttons
              Center(
                child: Column(
                  children: [
                    SizedBox(
                      width: 343,
                      height: 48,
                      child: Container(
                        decoration: BoxDecoration(
                          border: Border.all(
                            color: const Color(0xFFD2D6DB),
                            width: 1.0,
                          ),
                          borderRadius: BorderRadius.circular(14),
                        ),
                        child: GestureDetector(
                          onTap: _secondsRemaining == 0 ? _startCountdown : null,
                          child: Center(
                            child: Text(
                              "Resend Mail",
                              style: TextStyle(
                                fontSize: w * 0.045,
                                color: _secondsRemaining > 0
                                    ? Colors.grey
                                    : const Color(0xFF57C773),
                                decoration: _secondsRemaining > 0
                                    ? TextDecoration.none
                                    : TextDecoration.underline,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 24),
                    SizedBox(
                      width: 343,
                      height: 48,
                      child: ElevatedButton(
                        onPressed: _isOtpComplete
                            ? () {
                          Get.toNamed('/login');
                        }
                            : null,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: _isOtpComplete
                              ? const Color(0xFF57C773)
                              : Colors.grey,
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14),
                          ),
                        ),
                        child: Text(
                          "Continue",
                          style: TextStyle(fontSize: w * 0.045),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}