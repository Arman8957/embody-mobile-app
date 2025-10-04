import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:michaelcurranmc/features/home/home_workouts/controller/home_page_controller.dart';
import 'package:shimmer/shimmer.dart';
import 'package:michaelcurranmc/features/home/home_workouts/screen/see_all.dart';
import 'package:michaelcurranmc/features/home/home_workouts/widget/suggested_user_card.dart';
import '../../../../core/utils/constants/colors.dart';
import '../../../../core/common/styles/global_text_style.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final HomePageController controller = Get.put(HomePageController());

  @override
  void initState() {
    super.initState();
  
    if (Get.arguments != null && Get.arguments['refresh'] == true) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        controller.onRefresh();
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primaryBackground,
      body: RefreshIndicator(
        onRefresh: controller.onRefresh,
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          controller: controller.scrollController,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 16),
              _buildSuggestedUsersSection(context, controller),
              const SizedBox(height: 24),
              _buildDynamicPostsSection(context, controller),
            ],
          ),
        ),
      ),
    );
  }
}

Widget _buildSuggestedUsersSection(
  BuildContext context,
  HomePageController controller,
) {
  return Column(
    children: [
      Padding(
        padding: const EdgeInsets.symmetric(horizontal: 4),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text('Suggested For You', style: getTextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
            GestureDetector(
              onTap: () => Get.to(() => const SeeAllPage()),
              child: Text(
                'See All',
                style: getTextStyle(color: AppColors.greenbutton, fontWeight: FontWeight.w500, fontSize: 14),
              ),
            ),
          ],
        ),
      ),
      const SizedBox(height: 12),
      GetBuilder<HomePageController>(
        id: 'users',
        builder: (controller) {
          if (controller.userErrorMessage != null) {
            return Center(child: Text(controller.userErrorMessage!, style: getTextStyle(color: Colors.red)));
          }

          if (controller.isLoadingUsers) {
            return SizedBox(
              height: 168,
              child: Shimmer.fromColors(
                baseColor: Colors.grey[200]!,
                highlightColor: Colors.grey[100]!,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: 5,
                  itemBuilder: (context, index) => Container(
                    width: 150,
                    margin: const EdgeInsets.symmetric(horizontal: 5),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
              ),
            );
          }

          return SizedBox(
            height: 200,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: controller.suggestedUsers.length,
              separatorBuilder: (context, index) => const SizedBox(width: 10),
              itemBuilder: (context, index) => SuggestedUserCard(user: controller.suggestedUsers[index]),
            ),
          );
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
    id: 'posts',
    builder: (controller) {
      if (controller.errorMessage != null) {
        return Center(child: Text(controller.errorMessage!, style: getTextStyle(color: Colors.red)));
      }

      // ✅ FIX: Replaced the ListView with a single shimmer card widget.
      if (controller.allPosts.isEmpty && controller.isLoadingMore) {
        return Shimmer.fromColors(
          baseColor: Colors.grey[200]!,
          highlightColor: Colors.grey[100]!,
          child: const PostCardShimmer(), // Display just one shimmer card
        );
      }

      return ListView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        itemCount: controller.allPosts.length + (controller.isLoadingMore ? 1 : 0),
        itemBuilder: (context, index) {
          if (index == controller.allPosts.length) {
            return const Padding(
              padding: EdgeInsets.symmetric(vertical: 20.0),
              child: Center(child: CircularProgressIndicator()),
            );
          }
          final post = controller.allPosts[index];
          return controller.buildPostWidget(post, context);
        },
      );
    },
  );
}

class PostCardShimmer extends StatelessWidget {
  const PostCardShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 24.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const CircleAvatar(backgroundColor: Colors.white, radius: 20),
              const SizedBox(width: 10),
              Container(width: 120, height: 16, color: Colors.white),
            ],
          ),
          const SizedBox(height: 12),
          Container(
            width: double.infinity,
            height: 150,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
            ),
          ),
        ],
      ),
    );
  }
}