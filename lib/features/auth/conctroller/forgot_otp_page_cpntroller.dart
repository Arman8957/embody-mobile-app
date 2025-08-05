import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ForgotOtpController extends GetxController {
  final String email;
  ForgotOtpController(this.email);

  late List<TextEditingController> controllers;
  late List<FocusNode> focusNodes;
  int secondsRemaining = 60;
  bool isOtpComplete = false;

  @override
  void onInit() {
    super.onInit();
    controllers = List.generate(6, (_) => TextEditingController());
    focusNodes = List.generate(6, (_) => FocusNode());
    startCountdown();
  }

  void onChanged(String value, int index) {
    if (value.isNotEmpty && index < 5) {
      focusNodes[index + 1].requestFocus();
    }
    isOtpComplete = controllers.every((c) => c.text.isNotEmpty);
    update();
  }

  void startCountdown() {
    secondsRemaining = 60;
    update();
    Future.doWhile(() async {
      await Future.delayed(const Duration(seconds: 1));
      if (secondsRemaining > 0) {
        secondsRemaining--;
        update();
        return true;
      }
      return false;
    });
  }
}
