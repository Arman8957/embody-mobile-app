import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_rx/src/rx_types/rx_types.dart';
import 'package:get/get_state_manager/get_state_manager.dart';
import 'package:get/route_manager.dart';
import 'package:http/http.dart' as http;
import 'package:http_parser/http_parser.dart';
import 'package:michaelcurranmc/core/common/styles/global_text_style.dart';
import 'package:michaelcurranmc/core/services/storage_service.dart';
import 'package:michaelcurranmc/core/utils/constants/colors.dart';
import 'package:michaelcurranmc/features/workout/models/data_model.dart';
import 'package:michaelcurranmc/features/workout/models/exercise_model.dart'
    as exercise_model;
import 'package:michaelcurranmc/features/workout/models/workout_model.dart';
import 'package:michaelcurranmc/features/workout/screens/restday.dart';
import 'package:michaelcurranmc/features/workout/widgets/add_exercise_dialog.dart';
import 'package:michaelcurranmc/features/workout/widgets/share_workout.dart';
import 'package:mime/mime.dart';
import 'package:intl/intl.dart';
import 'package:michaelcurranmc/features/workout/workout_services/workout_service.dart';

class Workoutcontroller extends GetxController {
  RxString searchQuery = ''.obs;
  bool isplan = false;
  List<Workout> allworkouts = [];

  List<exercise_model.Exercise> allExercises = [];
  RxList<dynamic> workouts = <dynamic>[].obs;
  final Rxn<Workout> lastWorkout = Rxn<Workout>();
  var isLoading = false.obs;
  var istimeractive = false.obs;

  final WorkoutService workoutService = Get.put(WorkoutService());

  RxInt hour = 0.obs;
  RxInt minute = 0.obs;
  RxInt second = 0.obs;
  Timer? timer;

  RxList<Data> workoutslist = <Data>[].obs;
  // Cache the async read so we don't re-run the futures on every build
  final Future<List<String?>> _initFuture = Future.wait([
    StorageService.userId,
    StorageService.token,
  ]);

  //CONTROLLERS
  final titlecontroller = TextEditingController();
  final contentcontroller = TextEditingController();
  final captioncontroller = TextEditingController();

  Uri _buildEndpoint(String baseUrl, String endpointPath) {
    final base = Uri.parse(baseUrl);
    final normalizedBasePath = base.path.endsWith('/')
        ? base.path.substring(0, base.path.length - 1)
        : base.path;
    final normalizedEndpoint = endpointPath.startsWith('/')
        ? endpointPath.substring(1)
        : endpointPath;
    return base.replace(path: '$normalizedBasePath/$normalizedEndpoint');
  }

  Future<Workout?> ensureLastWorkoutLoaded() async {
    if (lastWorkout.value != null) return lastWorkout.value;
    try {
      final initData = await _initFuture; // [userId, token]
      final String? userId = initData[0];
      final String? token = initData[1];
      if (userId == null || token == null) return null;
      await fetchlastWorkout(userId, token);
      return lastWorkout.value;
    } catch (_) {
      return null;
    }
  }

  Future<bool> editWorkoutPlan({
    required String workoutId,
    required String title,
    required String description,
    required DateTime addWorkoutDate,
    bool isPublic = false,
    required List<exercise_model.Exercise> exercises,
  }) async {
    try {
      final formattedDate = DateFormat('yyyy-MM-dd').format(addWorkoutDate);

      final primaryType = exercises.isNotEmpty
          ? (exercises.first.type?.toString() ?? 'strength')
          : 'strength';

      final exercisesPayload = exercises.map((exercise) {
        final setsPayload = exercise.sets.map((set) {
          return {
            'setNumber': set.setNumber,
            'weight': set.weight,
            'reps': set.reps,
            'distance_km': set.distanceKm,
            'duration': set.duration,
          };
        }).toList();

        return {
          'name': exercise.name,
          'type': exercise.type?.toString() ?? 'strength',
          'sets': setsPayload,
        };
      }).toList();

      final response = await workoutService.editWorkout(
        workoutId: workoutId,
        title: title,
        description: description,
        type: primaryType,
        addWorkoutDate: formattedDate,
        isPublic: isPublic,
        exercises: exercisesPayload,
      );

      if (response != null) {
        await refreshData();
        return true;
      }

      return false;
    } catch (e) {
      Get.snackbar('Error', 'Failed to update workout: $e');
      return false;
    }
  }

  Future<Map<String, dynamic>> createPost({
    required String title,
    required String content,
    String? caption,
    bool isPublic = true,
    bool isFeatured = false,
    String? filePath,
    String? workoutId, // caller can pass an id; if null we'll resolve it
  }) async {
    const String baseUrl = "https://embody-michaelcurranmc.onrender.com";
    const String endpointPath = "/posts";
    final Uri endpoint = Uri.parse('$baseUrl$endpointPath');

    // Token
    final String? token = await StorageService.token;
    if (token == null) {
      throw Exception('Authentication token not found.');
    }

    isLoading.value = true;
    try {
      // --- Resolve a valid workout ID ---
      // Prefer the parameter; else use loaded lastWorkout; else try to load it now.
      String? resolvedWorkoutId = workoutId ?? lastWorkout.value?.id;
      if (resolvedWorkoutId == null || resolvedWorkoutId.isEmpty) {
        final last = await ensureLastWorkoutLoaded();

        debugPrint('✅ Last workout loaded: ${last?.title} (ID: ${last?.id})');
        resolvedWorkoutId = last?.id;
      }
      if (resolvedWorkoutId == null || resolvedWorkoutId.isEmpty) {
        throw Exception(
          'No workout found to share. Please complete a workout first.',
        );
      }

      debugPrint('✅ Using workout ID: $resolvedWorkoutId');

      // Build request
      final request = http.MultipartRequest('POST', endpoint)
        ..headers.addAll({'Authorization': 'Bearer $token'})
        ..fields.addAll({
          'user_id': await StorageService.userId ?? '',
          'title': title,
          'content': content,
          'caption': caption ?? '',
          'is_public': isPublic.toString(),
          'is_featured': isFeatured.toString(),
          'workout_id': resolvedWorkoutId, // <-- safe now
        });

      // 👉 Debug print before sending
      final debugReq = http.MultipartRequest('POST', endpoint)
        ..headers.addAll(request.headers)
        ..fields.addAll(request.fields)
        ..files.addAll(request.files);

      final debugStream = await debugReq.finalize().toBytes();
      print('➡️ Headers: ${debugReq.headers}');
      print('➡️ Fields: ${debugReq.fields}');
      print('➡️ Raw body:\n${utf8.decode(debugStream)}');

      // then continue with your actual request
      // final streamedResponse = await request.send();

      // Optional file
      if (filePath != null && filePath.isNotEmpty) {
        final mime = lookupMimeType(filePath) ?? 'application/octet-stream';
        final parts = mime.split('/');
        request.files.add(
          await http.MultipartFile.fromPath(
            'file',
            filePath,
            contentType: MediaType(parts.first, parts.last),
          ),
        );
      }

      // Send\
      debugPrint('➡️ Sending request...');
      final streamedResponse = await request.send();
      debugPrint('➡️ Response received.');
      final body = await streamedResponse.stream.bytesToString();
      debugPrint('✅ Response body: $body');

      if (streamedResponse.statusCode == 200 ||
          streamedResponse.statusCode == 201) {
        return json.decode(body) as Map<String, dynamic>;
      } else {
        throw HttpException(
          'Post failed (${streamedResponse.statusCode}): $body',
          uri: endpoint,
        );
      }
    } finally {
      isLoading.value = false; // ensure we reset regardless of success/failure
    }
  }

  Future<void> refreshData() async {
    try {
      isLoading.value = true;

      final initData = await _initFuture;
      final userId = initData[0];
      final token = initData[1];

      debugPrint('🔄 userId: $userId');
      debugPrint('🔄 token: ${token != null ? '***' : null}');

      if (userId != null && token != null) {
        await fetchUserWorkouts(userId, token);

        // sync strong-typed cache
        allworkouts = workouts.whereType<Workout>().toList();

        // build parsed dates (skip invalid/empty)
        final List<DateTime> createDates = allworkouts
            .map((w) => DateTime.tryParse(w.createdAt.trim()))
            .whereType<DateTime>()
            .toList();

        debugPrint('✅ workouts: ${allworkouts.length}');
        debugPrint('✅ parsed dates: ${createDates.length}');

        for (int i = 0; i < allworkouts.length; i++) {
          final w = allworkouts[i];
          final parsed = DateTime.tryParse(w.createdAt.trim());
          debugPrint(
            '[$i] '
            'title="${w.title}", '
            'created_at_raw="${w.createdAt}", '
            'parsed_date="${parsed?.toIso8601String() ?? '-'}", '
            'is_public=${w.isPublic}, '
            'timer_active=${w.timerActive}',
          );
        }
      }

      update();
    } catch (e) {
      Get.snackbar('Error', 'Failed to refresh data: $e');
    } finally {
      isLoading.value = false;
    }
  }

  void showWorkoutSummaryDialog(BuildContext context) {
    showDialog(
      context: context,
      barrierDismissible: false,
      barrierColor: Colors.black54,
      builder: (_) => ShareWorkout(),
    );
  }

  void showaddexercise(BuildContext context) {
    showDialog(
      context: context,
      barrierDismissible: false,
      barrierColor: Colors.black54,
      builder: (_) => AddExerciseDialog(),
    );
  }

  void showSavePlanDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return Dialog(
          backgroundColor: AppColors.primaryBackground,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16.0),
          ),
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Align(
                  alignment: Alignment.topRight,
                  child: IconButton(
                    icon: const Icon(Icons.close),
                    onPressed: () {
                      Navigator.of(context).pop();
                    },
                  ),
                ),
                const SizedBox(height: 16.0),
                Text(
                  'Upgrade to premium to save this workout',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: AppColors.textPrimary,
                  ),
                ),
                const SizedBox(height: 24.0),
                ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.greenbutton,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12.0),
                    ),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 48,
                      vertical: 16,
                    ),
                  ),
                  child: FittedBox(
                    child: Text(
                      'Upgrade To Premium',
                      style: getTextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                        color: AppColors.textWhite,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  void showRestDayDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return Dialog(
          backgroundColor: AppColors.primaryBackground,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16.0),
          ),
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    IconButton(
                      icon: const Icon(Icons.close),
                      onPressed: () {
                        Navigator.of(context).pop();
                      },
                    ),
                    const Text(
                      '24 June 025',
                      style: TextStyle(
                        fontSize: 18.0,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(width: 8.0),
                    Flexible(
                      child: ElevatedButton(
                        onPressed: () {
                          Get.to(Restday());
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.black,
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8.0),
                          ),
                          padding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 8,
                          ),
                        ),
                        child: FittedBox(child: const Text('Save Rest Day')),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 20.0),
                Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    'Date',
                    style: TextStyle(fontSize: 16.0, color: Colors.grey[700]),
                  ),
                ),
                const SizedBox(height: 8.0),
                TextFormField(
                  readOnly: true,
                  initialValue: '24 June 025',
                  decoration: InputDecoration(
                    suffixIcon: const Icon(Icons.calendar_today),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8.0),
                    ),
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 12.0,
                      vertical: 10.0,
                    ),
                  ),
                  onTap: () async {
                    await showDatePicker(
                      context: context,
                      initialDate: DateTime.now(),
                      firstDate: DateTime(2000),
                      lastDate: DateTime(2101),
                    );
                  },
                ),
                const SizedBox(height: 20.0),
                Row(
                  children: [
                    Checkbox(value: false, onChanged: (bool? newValue) {}),
                    Text(
                      'Description (Optional)',
                      style: TextStyle(fontSize: 16.0, color: Colors.grey[700]),
                    ),
                  ],
                ),
                const SizedBox(height: 8.0),
                TextFormField(
                  maxLines: 4,
                  decoration: InputDecoration(
                    hintText: 'e. g., Morning Run, Gym Session',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8.0),
                    ),
                    contentPadding: const EdgeInsets.all(12.0),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  // Show workout summary
  void showWorkoutSummary(
    exercise_model.Exercise exercise,
    BuildContext context,
  ) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: AppColors.cardsColor,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
          side: BorderSide(color: AppColors.buttoncolor),
        ),
        title: Text(
          '${exercise.name} Summary',
          style: getTextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w700,
            color: AppColors.textPrimary,
          ),
        ),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: exercise.sets
                .map(
                  (set) => Container(
                    margin: const EdgeInsets.symmetric(vertical: 4),
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: AppColors.primaryBackground,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Set ${set.setNumber}',
                          style: getTextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                            color: AppColors.textPrimary,
                          ),
                        ),
                        Text(
                          '${set.distanceKm} KM',
                          style: getTextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                            color: AppColors.textPrimary,
                          ),
                        ),
                        Text(
                          '${set.reps} Reps',
                          style: getTextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                            color: AppColors.textPrimary,
                          ),
                        ),
                        Text(
                          'Time: ${set.duration}',
                          style: getTextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                            color: AppColors.textPrimary,
                          ),
                        ),
                        Icon(
                          set.timerActive ? Icons.timer : Icons.timer_off,
                          color: AppColors.textSecondary,
                          size: 18,
                        ),
                      ],
                    ),
                  ),
                )
                .toList(),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(
              'Close',
              style: getTextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w700,
                color: AppColors.textColor,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Future<void> fetchUserWorkouts(String userId, String token) async {
    try {
      isLoading.value = true;

      var headers = {
        'Authorization': 'Bearer $token',
        'Content-Type': 'application/json',
      };

      var url = Uri.parse(
        'https://embody-michaelcurranmc.onrender.com/workout/user/$userId/workouts?limit=100',
      );

      var response = await http.get(url, headers: headers);

      if (response.statusCode == 200) {
        final decoded = jsonDecode(response.body);

        final List<dynamic>? rawList = decoded["data"] != null
            ? decoded["data"]["workouts"] as List<dynamic>?
            : null;

        if (rawList != null && rawList.isNotEmpty) {
          // ✅ Parse directly into Workout objects
          final parsed = rawList
              .map((item) => Workout.fromJson(item as Map<String, dynamic>))
              .toList();

          workouts.value = parsed;
        } else {
          workouts.clear();
        }
      } else {
        workouts.clear();
        debugPrint("Failed: ${response.reasonPhrase}");
      }
    } catch (e) {
      workouts.clear();
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> fetchlastWorkout(String userId, String token) async {
    try {
      isLoading.value = true;

      var headers = {
        'Authorization': 'Bearer $token',
        'Content-Type': 'application/json',
      };

      var url = Uri.parse(
        'https://embody-michaelcurranmc.onrender.com/workout/user/$userId/workouts',
      );

      var response = await http.get(url, headers: headers);

      if (response.statusCode == 200) {
        final decoded = jsonDecode(response.body);

        final List<dynamic>? rawList = decoded["data"] != null
            ? decoded["data"]["workouts"] as List<dynamic>?
            : null;

        if (rawList != null && rawList.isNotEmpty) {
          // Parse the entire list
          final parsed = rawList
              .map((item) => Workout.fromJson(item as Map<String, dynamic>))
              .toList();

          // ✅ Get the last workout from the parsed list
          lastWorkout.value = parsed.last;

          // You can also update the full list if needed
          workouts.value = parsed;
        } else {
          workouts.clear();
          lastWorkout.value = null; // Set to null if no workouts found
        }
      } else {
        workouts.clear();
        lastWorkout.value = null; // Set to null on failure
        debugPrint("Failed: ${response.reasonPhrase}");
      }
    } catch (e) {
      workouts.clear();
      lastWorkout.value = null; // Set to null on exception
      debugPrint("An exception occurred: $e");
    } finally {
      isLoading.value = false;
    }
  }

  void startTimer() {
    istimeractive.value = true;
    timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      second.value++;
      if (second.value >= 60) {
        second.value = 0;
        minute.value++;
        if (minute.value >= 60) {
          minute.value = 0;
          hour.value++;
        }
      }
    });
  }

  String formatTimer() {
    return "${hour.value.toString().padLeft(2, '0')}:${minute.value.toString().padLeft(2, '0')}:${second.value.toString().padLeft(2, '0')}";
  }

  void closetimer() {
    timer?.cancel();
    second.value = 0;
    minute.value = 0;
    hour.value = 0;
  }
}
