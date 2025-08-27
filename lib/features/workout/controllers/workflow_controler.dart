
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CreateWorkflowController extends GetxController {
  // Controllers for input (optional)
  final measurementController = TextEditingController();
  final timeController = TextEditingController();
  final repsController = TextEditingController();
  final namecontroller = TextEditingController();
    // Map to store TextEditingControllers for each set
  final Map<String, Map<int, Map<String, TextEditingController>>> setControllers = {};

  // Map to store timer states (remaining seconds and whether timer is running)
  final Map<String, Map<int, RxInt>> timerSeconds = {};
  final Map<String, Map<int, RxBool>> timerRunning = {};
  final Map<String, Map<int, RxString>> timerButtonText = {};
  // Exercise data
  RxString exerciseName = 'Test Exercise'.obs;
  RxString exerciseType = 'strength'.obs;




}
