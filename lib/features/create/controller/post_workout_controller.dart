import 'dart:async';
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:michaelcurranmc/core/common/styles/global_text_style.dart';
import 'package:michaelcurranmc/core/services/storage_service.dart';
import 'package:michaelcurranmc/core/utils/constants/colors.dart';
import 'package:michaelcurranmc/features/workout/models/data_model.dart';
import 'package:michaelcurranmc/features/workout/models/exercise_model.dart'
    as exercise_model;
import 'package:michaelcurranmc/features/workout/models/workout_model.dart';
import 'package:michaelcurranmc/features/workout/screens/restday.dart';
import 'package:michaelcurranmc/features/workout/widgets/add_exercise_dialog.dart';
import 'package:michaelcurranmc/features/workout/widgets/plan_summery.dart';
import 'package:michaelcurranmc/features/workout/widgets/share_workout.dart';

class PostWorkoutcontroller extends GetxController {
  RxString searchQuery = ''.obs;
  bool isplan = false;
  List<Workout> allworkouts = [];
  List<exercise_model.Exercise> allExercises = [];
  RxList<dynamic> workouts = <dynamic>[].obs;
  final Rxn<Workout> lastWorkout = Rxn<Workout>();
  var isLoading = false.obs;
  var istimeractive = false.obs;

  RxInt hour = 0.obs;
  RxInt minute = 0.obs;
  RxInt second = 0.obs;
  Timer? timer;

  RxList<Data> workoutslist = <Data>[].obs;

  // This future is not needed here; move logic to onInit
  // final Future<List<String?>> _initFuture = Future.wait([
  //   StorageService.userId,
  //   StorageService.token,
  // ]);

  @override
  void onInit() {
    super.onInit();
    // Start the refresh operation as soon as the controller is created
    refreshData();
  }

  Future<void> refreshData() async {
    try {
      isLoading.value = true;

      final initData = await Future.wait([
        StorageService.userId,
        StorageService.token,
      ]);
      final userId = initData[0];
      final token = initData[1];

      debugPrint(
        'DEBUG: Refreshing data - userId: $userId, token: ${token != null ? '***' : null}',
      );

      if (userId != null &&
          token != null &&
          userId.isNotEmpty &&
          token.isNotEmpty) {
        await fetchUserWorkouts(userId, token);
      } else {
        debugPrint('DEBUG: Invalid userId or token, skipping fetch');
        Get.snackbar('Error', 'Please sign in to load workouts');
        // If there's no auth, we still need to set isLoading to false
        isLoading.value = false;
      }

      update();
    } catch (e) {
      debugPrint('DEBUG: Error refreshing data: $e');
      Get.snackbar('Error', 'Failed to refresh data: $e');
    } finally {
      isLoading.value = false;
    }
  }

  // (The rest of your PostWorkoutcontroller methods remain the same)
  // ... (showWorkoutSummaryDialog, showaddexercise, etc.)

  Future<void> fetchUserWorkouts(String userId, String token) async {
    // This method is fine, no changes needed.
    // It already sets isLoading to true/false.
    // ... (Your existing fetchUserWorkouts code)
  }

  Future<void> fetchlastWorkout(String userId, String token) async {
    // This method is fine, no changes needed.
    // ... (Your existing fetchlastWorkout code)
  }

  void startTimer() {
    // ... (Your existing startTimer code)
  }

  // String formatTimer() {
  //   // ... (Your existing formatTimer code)
  // }

  void closetimer() {
    // ... (Your existing closetimer code)
  }
}