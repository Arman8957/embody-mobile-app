import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import 'package:michaelcurranmc/core/common/styles/global_text_style.dart';
import 'package:michaelcurranmc/features/profile/FriendsProfile/models/friend_workout_model.dart';
import 'package:michaelcurranmc/features/profile/UserProfile/controllers/profile_controller.dart';
import 'package:michaelcurranmc/features/profile/UserProfile/screens/friends.dart';
import 'package:michaelcurranmc/features/profile/widget/coustom_card.dart';
import 'package:michaelcurranmc/features/profile/widget/posts_card.dart';
import 'package:michaelcurranmc/features/progress/model/progress_model.dart';
import 'package:michaelcurranmc/features/progress/progressbydates/widget/progress_shimmer.dart';
import 'package:michaelcurranmc/features/progress/services/progress_services.dart';
import 'package:michaelcurranmc/features/workout/models/workout_model.dart'
    as api;
import 'package:michaelcurranmc/features/workout/screens/create_plan.dart';
import 'package:michaelcurranmc/features/workout/screens/create_workout.dart';
import 'package:michaelcurranmc/features/workout/widgets/body_strengthcard.dart';
import 'package:michaelcurranmc/features/workout/widgets/card_shimmer.dart';

class FriendsTabbaritem extends StatelessWidget {
  final ProfileController controller;

  const FriendsTabbaritem({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: MediaQuery.of(context).size.height * 0.80,
      width: double.infinity,
      child: TabBarView(
        children: [
          _FriendOverviewTab(controller: controller),
          _FriendPostsTab(controller: controller),
          ProfileListScreen(),
        ],
      ),
    );
  }
}

class _FriendOverviewTab extends StatefulWidget {
  final ProfileController controller;

  const _FriendOverviewTab({required this.controller});

  @override
  State<_FriendOverviewTab> createState() => _FriendOverviewTabState();
}

class _FriendOverviewTabState extends State<_FriendOverviewTab> {
  late final Future<ProgressModel> _progressFuture;
  final ProgressService _progressService = ProgressService();

  @override
  void initState() {
    super.initState();
    _progressFuture = _progressService.fetchUserProgress();
  }

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      if (widget.controller.isLoadingFriendWorkouts.value) {
        return const Center(child: ShimmerCardPlaceholder());
      }

      final List<FriendWorkout> workouts = widget.controller.friendWorkouts;

      if (workouts.isEmpty) {
        return const Center(child: Text('No workouts available.'));
      }

      return ListView(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
        children: [
          FutureBuilder<ProgressModel>(
            future: _progressFuture,
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return const SizedBox(
                  height: 90,
                  child: Center(child: CircularProgressIndicator()),
                );
              }

              if (snapshot.hasError || snapshot.data == null) {
                return Padding(
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  child: Text(
                    'Unable to load progress summary.',
                    style: getTextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                      color: Colors.black,
                    ),
                  ),
                );
              }

              final ProgressModel progress = snapshot.data!;
              final ProgressSummary summary = progress.twoWeeks;

              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      CoustomCard(
                        value: '${summary.totalWorkouts}',
                        title: 'Workouts',
                        color: const Color(0xffEDFCF2),
                        borderColor: const Color(0xff57C773),
                      ),
                      CoustomCard(
                        value: '${progress.streak} Days',
                        title: 'Streak',
                        color: const Color(0xffEFF8FF),
                        borderColor: const Color(0xff1570EF),
                      ),
                      CoustomCard(
                        value: '${summary.totalWeightLifted} KG',
                        title: 'Volume',
                        color: const Color(0xffFEF6EE),
                        borderColor: const Color(0xffF04438),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      Icon(Iconsax.clock, color: const Color(0xff4D5761)),
                      const SizedBox(width: 8),
                      Text(
                        'Workout Plans',
                        style: getTextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                          color: const Color(0xff4D5761),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                ],
              );
            },
          ),
          ...workouts.map((workout) {
            final api.Workout mappedWorkout = _convertFriendWorkout(workout);

            return Padding(
              padding: const EdgeInsets.only(bottom: 16),
              child: BodyStrengthCard(
                workout: mappedWorkout,
                onStartNow: () {
                  Get.to(
                    () => CreateWorkout(
                      prefill: mappedWorkout,
                      workoutid: mappedWorkout.id,
                    ),
                  );
                },
                onAddToPlan: () {
                  Get.to(
                    () => Createplan(
                      prefill: mappedWorkout,
                      workoutid: mappedWorkout.id,
                    ),
                  );
                },
              ),
            );
          }),
          const SizedBox(height: 8),
        ],
      );
    });
  }
}

class _FriendPostsTab extends StatelessWidget {
  final ProfileController controller;

  const _FriendPostsTab({required this.controller});

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final posts = controller.friendPosts;
      final isLoading = controller.isLoadingFriendPosts.value;
      final hasNext = controller.friendHasNextPage.value;

      if (posts.isEmpty && isLoading) {
        return const Center(child: ShimmerCardPlaceholder());
      }

      if (posts.isEmpty) {
        return const Center(child: Text('No posts available.'));
      }

      return NotificationListener<ScrollNotification>(
        onNotification: (notification) {
          if (notification.metrics.pixels >=
                  notification.metrics.maxScrollExtent - 200 &&
              !controller.isLoadingFriendPosts.value &&
              hasNext) {
            controller.loadMoreFriendPosts();
          }
          return false;
        },
        child: ListView.builder(
          padding: const EdgeInsets.only(bottom: 24),
          itemCount: posts.length + (hasNext ? 1 : 0),
          itemBuilder: (context, index) {
            if (index == posts.length) {
              return const Padding(
                padding: EdgeInsets.symmetric(vertical: 16),
                child: Center(child: ShimmerCardPlaceholder()),
              );
            }
            return PostsCard(post: posts[index]);
          },
        ),
      );
    });
  }
}

api.Workout _convertFriendWorkout(FriendWorkout workout) {
  return api.Workout(
    id: workout.id,
    title: workout.title,
    description: workout.description ?? '',
    isPublic: workout.isPublic,
    timerActive: workout.timerActive,
    createdAt: workout.createdAt?.toIso8601String() ?? '',
    exercises: workout.exercises
        .map(
          (exercise) => api.Exercise(
            id: exercise.id,
            name: exercise.name,
            type: exercise.type,
            sets: exercise.sets
                .map(
                  (set) => api.WorkoutSet(
                    reps: set.reps,
                    weight: set.weight,
                    duration: set.duration,
                    distanceKm: set.distanceKm ?? 0,
                  ),
                )
                .toList(),
          ),
        )
        .toList(),
    user: api.User(id: workout.user.id, displayName: workout.user.displayName),
  );
}
