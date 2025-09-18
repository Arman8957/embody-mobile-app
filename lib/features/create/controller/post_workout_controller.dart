import 'dart:async';
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:michaelcurranmc/core/services/storage_service.dart';
import 'package:michaelcurranmc/features/workout/models/data_model.dart';
import 'package:michaelcurranmc/features/workout/models/exercise_model.dart'
    as exercise_model;
import 'package:michaelcurranmc/features/create/model/post_workout_model.dart';

class PostWorkoutcontroller extends GetxController {
  RxString searchQuery = ''.obs;
  bool isplan = false;
  List<Workout> allworkouts = [];
  List<exercise_model.Exercise> allExercises = [];
  RxList<Workout> workouts = <Workout>[].obs;
  final Rxn<Workout> lastWorkout = Rxn<Workout>();
  var isLoading = false.obs;
  var istimeractive = false.obs;

  RxInt hour = 0.obs;
  RxInt minute = 0.obs;
  RxInt second = 0.obs;
  Timer? timer;

  RxList<Data> workoutslist = <Data>[].obs;

  final Future<List<String?>> _initFuture = Future.wait([
    StorageService.userId,
    StorageService.token,
  ]);

  @override
  void onInit() {
    super.onInit();
    refreshData();
  }

  Future<void> refreshData() async {
    try {
      isLoading.value = true;
      final initData = await _initFuture;
      final userId = initData[0];
      final token = initData[1];

      debugPrint(
        '🔄 Refreshing data - userId: $userId, token: ${token != null ? '***' : null}',
      );

      if (userId != null &&
          token != null &&
          userId.isNotEmpty &&
          token.isNotEmpty) {
        await fetchUserWorkouts(userId, token);
        await fetchlastWorkout(userId, token);
      } else {
        debugPrint('⚠️ Invalid userId or token, skipping fetch');
        Get.snackbar('Error', 'Please sign in to load workouts');
      }
    } catch (e) {
      debugPrint('⚠️ Error refreshing data: $e');
      Get.snackbar('Error', 'Failed to refresh data: $e');
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> fetchUserWorkouts(String userId, String token) async {
    try {
      isLoading.value = true;
      debugPrint('🔄 Fetching workouts for userId: $userId');

      var headers = {
        'Authorization': 'Bearer $token',
        'Content-Type': 'application/json',
      };
      var url = Uri.parse(
        'https://embody-michaelcurranmc.onrender.com/workout/user/$userId/workouts?limit=100',
      );
      var response = await http.get(url, headers: headers);

      debugPrint('✅ API Response Status: ${response.statusCode}');
      debugPrint('✅ RAW API Response Body: ${response.body}');

      if (response.statusCode == 200) {
        final decoded = jsonDecode(response.body);
        final List<dynamic>? rawList =
            decoded["data"]?["workouts"] as List<dynamic>?;

        if (rawList != null && rawList.isNotEmpty) {
          workouts.clear();
          for (var item in rawList) {
            try {
              final workout = Workout.fromJson(item as Map<String, dynamic>);
              workouts.add(workout);
              debugPrint(
                '✅ Added workout: ${workout.title} (ID: ${workout.id})',
              );
            } catch (e) {
              debugPrint('⚠️ Error parsing workout: $e, Item: $item');
            }
          }
          allworkouts = List.from(workouts);
          debugPrint('✅ Total workouts loaded: ${workouts.length}');
        } else {
          workouts.clear();
          debugPrint('⚠️ No workouts found in API response');
        }
      } else {
        workouts.clear();
        debugPrint(
          '⚠️ Failed to fetch workouts, Status: ${response.statusCode}, Body: ${response.body}',
        );
        Get.snackbar(
          'Error',
          'Failed to load workouts: ${response.statusCode}',
        );
      }
    } catch (e) {
      workouts.clear();
      debugPrint('⚠️ Exception in fetchUserWorkouts: $e');
      Get.snackbar('Error', 'Failed to fetch workouts: $e');
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> fetchlastWorkout(String userId, String token) async {
    try {
      isLoading.value = true;
      debugPrint('🔄 Fetching last workout for userId: $userId');

      var headers = {
        'Authorization': 'Bearer $token',
        'Content-Type': 'application/json',
      };
      var url = Uri.parse(
        'https://embody-michaelcurranmc.onrender.com/workout/user/$userId/workouts',
      );
      var response = await http.get(url, headers: headers);

      debugPrint('✅ API Response Status: ${response.statusCode}');
      debugPrint('✅ RAW API Response Body: ${response.body}');

      if (response.statusCode == 200) {
        final decoded = jsonDecode(response.body);
        final List<dynamic>? rawList =
            decoded["data"]?["workouts"] as List<dynamic>?;

        if (rawList != null && rawList.isNotEmpty) {
          final parsed = rawList
              .map((item) => Workout.fromJson(item as Map<String, dynamic>))
              .toList();
          lastWorkout.value = parsed.last;
          debugPrint(
            '✅ Last workout loaded: ${lastWorkout.value?.title} (ID: ${lastWorkout.value?.id})',
          );
          if (workouts.isEmpty) workouts.assignAll(parsed);
        } else {
          lastWorkout.value = null;
          debugPrint('⚠️ No last workout found in API response');
        }
      } else {
        lastWorkout.value = null;
        debugPrint(
          '⚠️ Failed to fetch last workout, Status: ${response.statusCode}',
        );
        Get.snackbar(
          'Error',
          'Failed to load last workout: ${response.statusCode}',
        );
      }
    } catch (e) {
      lastWorkout.value = null;
      debugPrint('⚠️ Exception in fetchlastWorkout: $e');
      Get.snackbar('Error', 'Failed to fetch last workout: $e');
    } finally {
      isLoading.value = false;
    }
  }

  void startTimer() {
    if (timer != null) return;
    timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (second.value < 59)
        second.value++;
      else if (minute.value < 59) {
        second.value = 0;
        minute.value++;
      } else {
        second.value = 0;
        minute.value = 0;
        hour.value++;
      }
    });
    istimeractive.value = true;
  }

  String formatTimer() =>
      '${hour.value.toString().padLeft(2, '0')}:${minute.value.toString().padLeft(2, '0')}:${second.value.toString().padLeft(2, '0')}';

  void closetimer() {
    timer?.cancel();
    timer = null;
    istimeractive.value = false;
    hour.value = 0;
    minute.value = 0;
    second.value = 0;
  }
}
