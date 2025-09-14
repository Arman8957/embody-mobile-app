// history_list.dart
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:michaelcurranmc/core/common/styles/global_text_style.dart';
import 'package:michaelcurranmc/core/services/storage_service.dart';
import 'package:michaelcurranmc/core/utils/constants/colors.dart';
import 'package:michaelcurranmc/features/workout/controllers/workout_controller.dart';
import 'package:michaelcurranmc/features/workout/controllers/workoutstate_controller.dart';

import 'package:michaelcurranmc/features/workout/widgets/card_shimmer.dart';

import 'package:michaelcurranmc/features/workout/models/workout_model.dart';
import 'package:michaelcurranmc/features/workout/widgets/work_history_card.dart';

class Historylist extends StatelessWidget {
  Historylist({super.key});

  final Workoutcontroller workoutController = Get.put(
    Workoutcontroller(),
    permanent: true,
  );
  // Make sure stats controller is available (lightweight, stateless)
  final WorkoutStatsController statsController = Get.put(
    WorkoutStatsController(),
    permanent: true,
  );

  // Cache the async read so we don't re-run the futures on every build
  final Future<List<String?>> _initFuture = Future.wait([
    StorageService.userId,
    StorageService.token,
  ]);

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<List<String?>>(
      future: _initFuture,
      builder: (context, snapshot) {
        if (snapshot.connectionState != ConnectionState.done) {
          return const Scaffold(
            backgroundColor: AppColors.primaryBackground,
            body: Center(child: CircularProgressIndicator()),
          );
        }

        final values = snapshot.data ?? [];
        final String? userId = values.isNotEmpty ? values[0] : null;
        final String? token = values.length > 1 ? values[1] : null;

        if (userId == null ||
            token == null ||
            userId.isEmpty ||
            token.isEmpty) {
          return Scaffold(
            backgroundColor: AppColors.primaryBackground,
            body: Center(
              child: Text(
                'Please sign in to view history',
                style: getTextStyle(),
              ),
            ),
          );
        }

        if (workoutController.workouts.isEmpty &&
            !workoutController.isLoading.value) {
          workoutController.fetchUserWorkouts(userId, token);
        }

        return Scaffold(
          backgroundColor: AppColors.primaryBackground,
          body: Obx(() {
            if (workoutController.isLoading.value) {
              return const Padding(
                padding: EdgeInsets.all(16.0),
                child: CardShimmer(),
              );
            }

            if (workoutController.workouts.isEmpty) {
              return Center(
                child: Text("No workout history found", style: getTextStyle()),
              );
            }

            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildHeaderRow(
                  title:
                      "Recent Activities (${workoutController.workouts.length})",
                ),
                SizedBox(height: 8),
                Expanded(
                  child: ListView.separated(
                    padding: const EdgeInsets.symmetric(vertical: 8),
                    itemCount: workoutController.workouts.length,
                    separatorBuilder: (_, __) => const SizedBox(height: 12),
                    itemBuilder: (context, index) {
                      final item = workoutController.workouts[index];

                      // ensure type safety — controller already parses to Workout
                      final Workout workout = (item is Workout)
                          ? item
                          : Workout.fromJson(item as Map<String, dynamic>);

                      return Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16.0),
                        child: WorkHistoryCard(
                          workout: workout,

                          // wire your start-now flow
                        ),
                      );
                    },
                  ),
                ),
              ],
            );
          }),
        );
      },
    );
  }

  Widget _buildHeaderRow({required String title}) {
    return Padding(
      padding: const EdgeInsets.only(left: 16.0, right: 16, top: 16),
      child: Text(
        title,
        style: getTextStyle(
          fontSize: 20,
          fontWeight: FontWeight.w600,
          color: AppColors.textPrimary,
        ),
      ),
    );
  }
}
