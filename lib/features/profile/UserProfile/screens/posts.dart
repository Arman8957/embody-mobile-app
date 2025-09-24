// posts.dart
import 'package:flutter/material.dart';
import 'package:get/Get.dart';
import 'package:michaelcurranmc/features/profile/UserProfile/controllers/profile_controller.dart';
import 'package:michaelcurranmc/features/profile/widget/posts_card.dart';

class Posts extends StatelessWidget {
  const Posts({super.key});

  @override
  Widget build(BuildContext context) {
    final ProfileController controller = Get.find<ProfileController>();
    final ScrollController scrollController = ScrollController();

    // Set up pagination listener
    scrollController.addListener(() {
      if (scrollController.position.pixels >=
              scrollController.position.maxScrollExtent - 200 &&
          controller.hasNextPage.value &&
          !controller.isFetchingPosts.value) {
        controller.fetchUserPosts(
          afterId: controller.nextCursor.value?.id,
          afterCreatedAt: controller.nextCursor.value?.createdAt,
        );
      }
    });

    return Obx(() {
      if (controller.posts.isEmpty && controller.isFetchingPosts.value) {
        return const Center(child: CircularProgressIndicator());
      }
      if (controller.posts.isEmpty) {
        return const Center(child: Text('No posts available.'));
      }
      return Column(
        children: [
          Expanded(
            child: ListView.builder(
              controller: scrollController,
              itemCount:
                  controller.posts.length +
                  (controller.hasNextPage.value ? 1 : 0),
              itemBuilder: (context, index) {
                if (index == controller.posts.length) {
                  return const Center(child: CircularProgressIndicator());
                }
                final post = controller.posts[index];
                return PostsCard(post: post);
              },
            ),
          ),
        ],
      );
    });
  }
}
