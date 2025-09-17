import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:michaelcurranmc/core/common/styles/global_text_style.dart';
import 'package:michaelcurranmc/core/utils/constants/colors.dart';
import 'package:michaelcurranmc/features/create/controller/post_workout_controller.dart';
import 'package:michaelcurranmc/features/workout/widgets/card_shimmer.dart';
import 'package:michaelcurranmc/features/workout/models/workout_model.dart';
import 'package:michaelcurranmc/features/workout/widgets/work_history_card.dart';

class PostHistorylist extends StatelessWidget {
  PostHistorylist({super.key});

  final PostWorkoutcontroller postworkoutController =
      Get.put(PostWorkoutcontroller());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primaryBackground,
      body: Obx(() {
        // Step 1: Handle loading state
        if (postworkoutController.isLoading.value) {
          debugPrint('DEBUG: Workouts are loading...');
          return const Padding(
            padding: EdgeInsets.all(16.0),
            child: CardShimmer(),
          );
        }

        // Step 2: Handle empty data state after loading is complete
        if (postworkoutController.workouts.isEmpty) {
          debugPrint('DEBUG: No workouts available to display.');
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text("No workout history found", style: getTextStyle()),
                const SizedBox(height: 16),
                Text(
                  "Create a workout to share it with your post",
                  style: getTextStyle(
                    fontSize: 14,
                    color: AppColors.textSecondary,
                  ),
                ),
                const SizedBox(height: 16),
                ElevatedButton(
                  onPressed: () {
                    debugPrint('DEBUG: Retrying fetch...');
                    postworkoutController.refreshData();
                  },
                  child: const Text('Retry'),
                ),
                const SizedBox(height: 16),
                ElevatedButton(
                  onPressed: () => Get.back(),
                  child: const Text('Back'),
                ),
              ],
            ),
          );
        }

        // Step 3: Display data
        debugPrint(
          'DEBUG: Displaying ${postworkoutController.workouts.length} workouts.',
        );
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildHeaderRow(
              title:
                  "Select Workout to Share (${postworkoutController.workouts.length})",
            ),
            const SizedBox(height: 8),
            Expanded(
              child: ListView.separated(
                padding: const EdgeInsets.symmetric(vertical: 8),
                itemCount: postworkoutController.workouts.length,
                separatorBuilder: (_, __) => const SizedBox(height: 12),
                itemBuilder: (context, index) {
                  final workout =
                      postworkoutController.workouts[index] as Workout;
                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16.0),
                    child: GestureDetector(
                      onTap: () {
                        if (workout.id.isNotEmpty) {
                          Get.back(result: workout);
                        } else {
                          Get.snackbar(
                            'Error',
                            'Selected workout has an invalid ID',
                            snackPosition: SnackPosition.BOTTOM,
                          );
                        }
                      },
                      child: WorkHistoryCard(workout: workout),
                    ),
                  );
                },
              ),
            ),
          ],
        );
      }),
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
