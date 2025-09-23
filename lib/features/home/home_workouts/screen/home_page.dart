import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:michaelcurranmc/features/home/home_workouts/controller/home_page_controller.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import 'package:shimmer/shimmer.dart';
import 'package:michaelcurranmc/features/home/home_workouts/screen/see_all.dart';
import 'package:michaelcurranmc/features/home/home_workouts/widget/suggested_user_card.dart';
import 'package:michaelcurranmc/features/home/home_workouts/widget/workout_step.dart';
import 'package:michaelcurranmc/features/home/home_workouts/widget/info_card.dart';
import 'package:michaelcurranmc/features/home/home_workouts/screen/comment.dart';
import 'package:michaelcurranmc/features/home/home_workdetails/screen/home_workdetails.dart';
import 'package:michaelcurranmc/features/workout/models/workout_model.dart';
import '../../../../core/utils/constants/icon_path.dart';
import '../../home_workdetails/widget/social_icon.dart';
import '../../../../core/utils/constants/colors.dart';
import '../../../../core/common/styles/global_text_style.dart';
import '../../../../core/utils/constants/image_path.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(HomePageController());

    if (Get.arguments != null && Get.arguments['refresh'] == true) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        controller.onRefresh();
      });
    }

    return Scaffold(
      backgroundColor: AppColors.primaryBackground,
      body: RefreshIndicator(
        onRefresh: controller.onRefresh,
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(10),
          controller: controller.scrollController,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildStaticExamplePost(context, controller),
              const SizedBox(height: 16),
              _buildSuggestedUsersSection(context, controller),
              const SizedBox(height: 20),
              _buildDynamicPostsSection(context, controller),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildStaticExamplePost(
    BuildContext context,
    HomePageController controller,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ListTile(
          leading: CircleAvatar(
            radius: 24,
            backgroundColor: AppColors.logoBg,
            child: Text(
              'JF',
              style: getTextStyle(
                color: AppColors.primaryBackground,
                fontWeight: FontWeight.bold,
                fontSize: 16,
              ),
            ),
          ),
          title: Row(
            children: [
              Text(
                'JaneFisher',
                style: getTextStyle(
                  fontWeight: FontWeight.w600,
                  fontSize: 16,
                  color: AppColors.blackColor,
                ),
              ),
              const SizedBox(width: 4),
              Image.asset(ImagePath.check, width: 16, height: 16),
            ],
          ),
          subtitle: Text(
            'Yesterday',
            style: getTextStyle(fontSize: 14, color: AppColors.blackText),
          ),
        ),
        const SizedBox(height: 8),
        Text(
          'Chest + Tris',
          style: getTextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: AppColors.blackColor,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          'Overall: A. Pump: A. Stamina: A. Sleep: 9. Calories: 804',
          style: getTextStyle(color: AppColors.blackText, fontSize: 14),
        ),
        const SizedBox(height: 10),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: const [
            InfoCard(title: 'Exes', value: '4'),
            InfoCard(title: 'Sets', value: '16'),
            InfoCard(title: 'Reps', value: '120'),
            InfoCard(title: 'Duration', value: '60 mins'),
            InfoCard(title: 'Volume', value: '2.78 KG'),
          ],
        ),
        const SizedBox(height: 20),
        GetBuilder<HomePageController>(
          builder: (controller) => Container(
            decoration: const BoxDecoration(
              border: Border(
                top: BorderSide(color: AppColors.borderColor, width: 1),
                bottom: BorderSide(color: AppColors.borderColor, width: 1),
              ),
            ),
            height: 300,
            child: Stack(
              children: [
                PageView(
                  controller: controller.pageController,
                  onPageChanged: controller.onPageChanged,
                  children: [
                    Align(
                      alignment: Alignment.topCenter,
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const WorkoutStep(title: '6 sets Bench Press'),
                          const WorkoutStep(title: '4 sets Chest Dip'),
                          const WorkoutStep(
                            title: '1 sets Triceps Extension (Cable)',
                          ),
                          const WorkoutStep(
                            title: '1 sets Single Arm Triceps Pushdown (Cable)',
                          ),
                          const WorkoutStep(title: 'Treadmill'),
                          const SizedBox(height: 0),
                          GestureDetector(
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => HomeWorkoutDetails(
                                    workout: Workout(
                                      id: '1',
                                      title: 'Chest + Tris',
                                      description:
                                          'A great workout for chest and triceps.',
                                      isPublic: true,
                                      timerActive: false,
                                      user: User(
                                        id: '1',
                                        displayName: 'JaneFisher',
                                      ),
                                      exercises: [
                                        Exercise(
                                          id: '1',
                                          name: 'Bench Press',
                                          type: 'Strength',
                                          sets: [
                                            WorkoutSet(
                                              reps: 8,
                                              weight: 100,
                                              duration: '60',
                                            ),
                                            WorkoutSet(
                                              reps: 8,
                                              weight: 100,
                                              duration: '60',
                                            ),
                                            WorkoutSet(
                                              reps: 8,
                                              weight: 100,
                                              duration: '60',
                                            ),
                                            WorkoutSet(
                                              reps: 8,
                                              weight: 100,
                                              duration: '60',
                                            ),
                                            WorkoutSet(
                                              reps: 8,
                                              weight: 100,
                                              duration: '60',
                                            ),
                                            WorkoutSet(
                                              reps: 8,
                                              weight: 100,
                                              duration: '60',
                                            ),
                                          ],
                                        ),
                                        Exercise(
                                          id: '2',
                                          name: 'Chest Dip',
                                          type: 'Strength',
                                          sets: [
                                            WorkoutSet(
                                              reps: 10,
                                              weight: 50,
                                              duration: '60',
                                            ),
                                            WorkoutSet(
                                              reps: 10,
                                              weight: 50,
                                              duration: '60',
                                            ),
                                            WorkoutSet(
                                              reps: 10,
                                              weight: 50,
                                              duration: '60',
                                            ),
                                            WorkoutSet(
                                              reps: 10,
                                              weight: 50,
                                              duration: '60',
                                            ),
                                          ],
                                        ),
                                        Exercise(
                                          id: '3',
                                          name: 'Triceps Extension (Cable)',
                                          type: 'Strength',
                                          sets: [
                                            WorkoutSet(
                                              reps: 12,
                                              weight: 20,
                                              duration: '60',
                                            ),
                                          ],
                                        ),
                                        Exercise(
                                          id: '4',
                                          name:
                                              'Single Arm Triceps Pushdown (Cable)',
                                          type: 'Strength',
                                          sets: [
                                            WorkoutSet(
                                              reps: 12,
                                              weight: 15,
                                              duration: '60',
                                            ),
                                          ],
                                        ),
                                        Exercise(
                                          id: '5',
                                          name: 'Treadmill',
                                          type: 'Cardio',
                                          sets: [
                                            WorkoutSet(
                                              reps: 0,
                                              weight: 0,
                                              duration: '30',
                                            ),
                                          ],
                                        ),
                                      ],
                                    ),
                                    imageUrl:
                                        'assets/images/gymimage.png', // Static image for example
                                    userName: 'JaneFisher',
                                    createdAt: DateTime.now().toIso8601String(),
                                    likeCount: 1300,
                                    commentCount: 10,
                                    isLiked: false,
                                    postId: 'd4885cb5-134a-4701-830a-fd1462f4f94d',
                                  ),
                                ),
                              );
                            },
                            child: Text(
                              'See 2 more exercises',
                              style: getTextStyle(
                                fontWeight: FontWeight.w500,
                                fontSize: 10,
                                color: AppColors.blackColor,
                              ),
                            ),
                          ),
                          const SizedBox(height: 30),
                        ],
                      ),
                    ),
                    GridView.count(
                      crossAxisCount: 1,
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      childAspectRatio: 3 / 3,
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(12),
                          child: Image.asset(
                            'assets/images/gymimage.png',
                            fit: BoxFit.cover,
                            width: double.infinity,
                            height: double.infinity,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
                Positioned(
                  bottom: 8,
                  left: 0,
                  right: 0,
                  child: Center(
                    child: SmoothPageIndicator(
                      controller: controller.pageController,
                      count: 2,
                      effect: const WormEffect(
                        dotHeight: 8,
                        dotWidth: 8,
                        activeDotColor: AppColors.greenbutton,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 20),
        Padding(
          padding: const EdgeInsets.only(left: 10.0, right: 8.0),
          child: Row(
            children: [
              const SocialIcon(iconPath: IconPath.react, label: '1.3k'),
              const SizedBox(width: 40),
              SocialIcon(
                iconPath: IconPath.comment,
                label: '10',
                onTap: () async {
                  await Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => CommentPage(
                        postId: 'd4885cb5-134a-4701-830a-fd1462f4f94d',
                      ),
                    ),
                  );
                  controller.onRefresh();
                },
              ),
              const SizedBox(width: 40),
              const SocialIcon(iconPath: IconPath.share, label: '3'),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildSuggestedUsersSection(
    BuildContext context,
    HomePageController controller,
  ) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Suggested For You',
                style: getTextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                  color: AppColors.blackColor,
                ),
              ),
              GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const SeeAllPage()),
                  );
                },
                child: Text(
                  'See All',
                  style: getTextStyle(
                    color: AppColors.greenbutton,
                    fontWeight: FontWeight.w500,
                    fontSize: 14,
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 10),
        GetBuilder<HomePageController>(
          builder: (controller) {
            if (controller.userErrorMessage != null) {
              return Center(
                child: Padding(
                  padding: const EdgeInsets.all(20.0),
                  child: Text(
                    controller.userErrorMessage!,
                    style: getTextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: Colors.red,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
              );
            } else if (controller.isLoadingUsers) {
              return SizedBox(
                height: 168,
                child: Shimmer.fromColors(
                  baseColor: const Color(0xFF52525B),
                  highlightColor: const Color(0xFF18181B),
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    itemCount: 5,
                    padding: const EdgeInsets.symmetric(horizontal: 10),
                    separatorBuilder: (context, index) =>
                        const SizedBox(width: 10),
                    itemBuilder: (context, index) => Container(
                      width: 150,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                  ),
                ),
              );
            } else {
              return SizedBox(
                height: 200,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  itemCount: controller.suggestedUsers.length,
                  padding: const EdgeInsets.symmetric(horizontal: 10),
                  separatorBuilder: (context, index) =>
                      const SizedBox(width: 10),
                  itemBuilder: (context, index) =>
                      SuggestedUserCard(user: controller.suggestedUsers[index]),
                ),
              );
            }
          },
        ),
      ],
    );
  }

  Widget _buildDynamicPostsSection(
    BuildContext context,
    HomePageController controller,
  ) {
    return GetBuilder<HomePageController>(
      builder: (controller) {
        if (controller.errorMessage != null) {
          return Center(
            child: Padding(
              padding: const EdgeInsets.all(20.0),
              child: Text(
                controller.errorMessage!,
                style: getTextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: Colors.red,
                ),
                textAlign: TextAlign.center,
              ),
            ),
          );
        } else if (controller.allPosts.isEmpty && controller.isLoadingMore) {
          return Center(
            child: Shimmer.fromColors(
              baseColor: const Color.fromARGB(255, 28, 151, 49)!,
              highlightColor: Colors.grey[500]!,
              child: Text(
                "Loading posts...",
                style: getTextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: AppColors.primaryBackground,
                ),
                textAlign: TextAlign.center,
              ),
            ),
          );
        } else {
          return ListView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount:
                controller.allPosts.length + (controller.isLoadingMore ? 1 : 0),
            itemBuilder: (context, index) {
              if (index == controller.allPosts.length) {
                return Center(
                  child: Shimmer.fromColors(
                    baseColor: Colors.grey[800]!,
                    highlightColor: Colors.grey[500]!,
                    child: Text(
                      "Loading more posts......!!",
                      style: getTextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: AppColors.primaryBackground,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                );
              }
              final post = controller.allPosts[index];
              return controller.buildPostWidget(post, context);
            },
          );
        }
      },
    );
  }
}
