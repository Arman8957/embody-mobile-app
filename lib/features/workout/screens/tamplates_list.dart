import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:michaelcurranmc/core/common/styles/global_text_style.dart';
import 'package:michaelcurranmc/core/services/storage_service.dart';
import 'package:michaelcurranmc/core/utils/constants/colors.dart';
import 'package:michaelcurranmc/features/profile/UserProfile/screens/subscription.dart';
import 'package:michaelcurranmc/features/workout/controllers/workout_controller.dart';
import 'package:michaelcurranmc/features/workout/screens/create_workout.dart';
import 'package:michaelcurranmc/features/workout/widgets/body_strengthcard.dart';
import 'package:michaelcurranmc/features/workout/widgets/card_shimmer.dart';
import 'package:shimmer/shimmer.dart';

class Tamplateslist extends StatelessWidget {
  Tamplateslist({super.key});

  final Workoutcontroller workoutController = Get.put(Workoutcontroller());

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
        // still loading storage values
        if (snapshot.connectionState != ConnectionState.done) {
          return const Scaffold(
            backgroundColor: AppColors.primaryBackground,
            body: Center(child: CircularProgressIndicator()),
          );
        }

        final values = snapshot.data ?? [];
        final String? userId = values.isNotEmpty ? values[0] : null;
        final String? token = values.length > 1 ? values[1] : null;

        // if credentials missing show a friendly message
        if (userId == null ||
            token == null ||
            userId.isEmpty ||
            token.isEmpty) {
          return Scaffold(
            backgroundColor: AppColors.primaryBackground,
            body: Center(
              child: Text(
                'Please sign in to view templates',
                style: getTextStyle(),
              ),
            ),
          );
        }

        // Trigger fetch once if needed (guard prevents repeated fetches while loading/data present)
        if (workoutController.workouts.isEmpty &&
            !workoutController.isLoading.value) {
          workoutController.fetchUserWorkouts(userId, token);
        }

        return Scaffold(
          backgroundColor: AppColors.primaryBackground,
          body: Obx(() {
            if (workoutController.isLoading.value) {
              // show shimmer placeholders while loading
              return Padding(
                padding: const EdgeInsets.all(16.0),
                child: CardShimmer(),
              );
            }

            if (workoutController.workouts.isEmpty) {
              return Center(
                child: Text("No workouts found", style: getTextStyle()),
              );
            }

            return SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildHeaderRow(
                    context,
                    title:
                        "My Templates (${workoutController.workouts.length})",
                  ),
                  SizedBox(
                    height: MediaQuery.of(context).size.height * 0.70,
                    child: ListView.builder(
                      padding: const EdgeInsets.symmetric(vertical: 8),
                      itemCount: workoutController.workouts.length,
                      itemBuilder: (context, index) {
                        final workout = workoutController.workouts[index];
                        return BodyStrengthCard(
                          workout: workout,
                          onStartNow: () {
                            Get.to(() => const CreateWorkout());
                          },
                          onAddToPlan: () {
                            workoutController.showSavePlanDialog(context);
                          },
                        );
                      },
                    ),
                  ),
                  const SizedBox(height: 16),
                  _buildUpgradeMessage(),
                ],
              ),
            );
          }),
        );
      },
    );
  }

  Widget _buildHeaderRow(BuildContext context, {String? title}) {
    return Padding(
      padding: const EdgeInsets.only(left: 16.0, right: 16, top: 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title ?? 'My Templates (0)',
            style: getTextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w600,
              color: AppColors.textPrimary,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildUpgradeMessage() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
      child: RichText(
        text: TextSpan(
          style: TextStyle(fontSize: 16, color: AppColors.textSecondary),
          children: [
            const TextSpan(text: 'You have 2 more left. '),
            TextSpan(
              text: 'Upgrade to premium',
              style: TextStyle(
                fontSize: 16,
                color: const Color(0xFFF06A3D),
                decoration: TextDecoration.underline,
              ),
              recognizer: TapGestureRecognizer()
                ..onTap = () {
                  Get.to(() => Subscription());
                },
            ),
            const WidgetSpan(child: SizedBox(width: 4)),
            const TextSpan(text: 'to create unlimited templates.'),
          ],
        ),
      ),
    );
  }
}
