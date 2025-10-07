import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import 'package:michaelcurranmc/core/common/styles/global_text_style.dart';
import 'package:michaelcurranmc/features/profile/FriendsProfile/models/friend_workout_model.dart';
import 'package:michaelcurranmc/features/profile/UserProfile/controllers/profile_controller.dart';
import 'package:michaelcurranmc/features/profile/UserProfile/screens/friends.dart';
import 'package:michaelcurranmc/features/profile/widget/coustom_card.dart';
import 'package:michaelcurranmc/features/profile/widget/posts_card.dart';
import 'package:michaelcurranmc/features/profile/widget/strength_card.dart';
import 'package:intl/intl.dart';
import 'package:michaelcurranmc/features/workout/screens/addplan.dart';
import 'package:michaelcurranmc/features/workout/screens/create_plan.dart';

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

class _FriendOverviewTab extends StatelessWidget {
  final ProfileController controller;

  const _FriendOverviewTab({required this.controller});

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      if (controller.isLoadingFriendWorkouts.value) {
        return const Center(child: CircularProgressIndicator());
      }

      final List<FriendWorkout> workouts = controller.friendWorkouts;

      if (workouts.isEmpty) {
        return const Center(child: Text('No workouts available.'));
      }

      final int totalWorkouts = workouts.length;
      final int totalExercises = workouts.fold(
        0,
        (sum, workout) => sum + workout.totalExercises,
      );
      final int totalSets = workouts.fold(
        0,
        (sum, workout) => sum + workout.totalSets,
      );

      return ListView(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  CoustomCard(
                    value: '$totalWorkouts',
                    title: 'Workouts',
                    color: const Color(0xffEDFCF2),
                    borderColor: const Color(0xff57C773),
                  ),
                  CoustomCard(
                    value: '$totalExercises',
                    title: 'Exercises',
                    color: const Color(0xffEFF8FF),
                    borderColor: const Color(0xff1570EF),
                  ),
                  CoustomCard(
                    value: '$totalSets',
                    title: 'Sets',
                    color: const Color(0xffFEF6EE),
                    borderColor: const Color(0xffF04438),
                  ),
                ],
              ),
              SizedBox(height: 16),
              Row(
                children: [
                  Icon(Iconsax.clock, color: const Color(0xff4D5761)),
                  SizedBox(width: 8),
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
            ],
          ),
          const SizedBox(height: 16),
          ...workouts.map((workout) {
            final stats = _FriendWorkoutStats.fromWorkout(workout);
            final createdLabel = stats.dateLabel;
            return Padding(
              padding: const EdgeInsets.only(bottom: 16),
              child: Strengthcard(
                title: workout.title.isNotEmpty
                    ? workout.title
                    : 'Untitled Workout',
                date: createdLabel,
                exes: stats.totalExercises.toString(),
                sets: stats.totalSets.toString(),
                reps: stats.totalReps.toString(),
                duration: stats.durationLabel,
                volume: stats.volumeLabel,
                onAdd: () {
                  Get.to(Createplan());
                },
                onClose: null,
              ),
            );
          }),
          const SizedBox(height: 8),
        ],
      );
    });
  }
}

class _FriendWorkoutStats {
  _FriendWorkoutStats({
    required this.totalExercises,
    required this.totalSets,
    required this.totalReps,
    required this.totalDuration,
    required this.totalVolume,
    required this.createdAt,
  });

  final int totalExercises;
  final int totalSets;
  final int totalReps;
  final int totalDuration;
  final int totalVolume;
  final DateTime? createdAt;

  static final DateFormat _dateFormat = DateFormat('EEE, MMM d, yyyy');

  String get dateLabel =>
      createdAt != null ? _dateFormat.format(createdAt!) : 'Unknown date';
  String get durationLabel => totalDuration > 0 ? '$totalDuration' : '0';
  String get volumeLabel => totalVolume > 0 ? '$totalVolume' : '0';

  factory _FriendWorkoutStats.fromWorkout(FriendWorkout workout) {
    int reps = 0;
    int duration = 0;
    int volume = 0;

    for (final exercise in workout.exercises) {
      for (final set in exercise.sets) {
        reps += set.reps;
        duration += int.tryParse(set.duration) ?? 0;
        volume += (set.weight * set.reps);
      }
    }

    return _FriendWorkoutStats(
      totalExercises: workout.totalExercises,
      totalSets: workout.totalSets,
      totalReps: reps,
      totalDuration: duration,
      totalVolume: volume,
      createdAt: workout.createdAt,
    );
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
        return const Center(child: CircularProgressIndicator());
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
                child: Center(child: CircularProgressIndicator()),
              );
            }
            return PostsCard(post: posts[index]);
          },
        ),
      );
    });
  }
}
