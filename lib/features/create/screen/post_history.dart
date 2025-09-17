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

class PostHistorylist extends StatelessWidget {
  PostHistorylist({super.key});

  final Workoutcontroller workoutController = Get.put(
    Workoutcontroller(),
    permanent: true,
  );
  final WorkoutStatsController statsController = Get.put(
    WorkoutStatsController(),
    permanent: true,
  );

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
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text("No workout history found", style: getTextStyle()),
                    const SizedBox(height: 16),
                    ElevatedButton(
                      onPressed: () => Get.back(),
                      child: const Text('Back'),
                    ),
                  ],
                ),
              );
            }

            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildHeaderRow(
                  title: "Select Workout to Share (${workoutController.workouts.length})",
                ),
                const SizedBox(height: 8),
                Expanded(
                  child: ListView.separated(
                    padding: const EdgeInsets.symmetric(vertical: 8),
                    itemCount: workoutController.workouts.length,
                    separatorBuilder: (_, __) => const SizedBox(height: 12),
                    itemBuilder: (context, index) {
                      final item = workoutController.workouts[index];

                      final Workout workout = (item is Workout)
                          ? item
                          : Workout.fromJson(item as Map<String, dynamic>);

                      return Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16.0),
                        child: GestureDetector(
                          onTap: () {
                            Get.back(result: workout);
                          },
                          child: WorkHistoryCard(
                            workout: workout,
                          ),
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
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Text(
              title,
              style: getTextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w600,
                color: AppColors.textPrimary,
              ),
            ),
          ),
          IconButton(
            icon: const Icon(Icons.close),
            onPressed: () => Get.back(),
          ),
        ],
      ),
    );
  }
}
