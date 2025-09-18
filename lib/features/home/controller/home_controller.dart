import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:michaelcurranmc/core/services/storage_service.dart';
import 'package:michaelcurranmc/features/create/controller/post_workout_controller.dart';
import 'package:michaelcurranmc/features/create/model/post_workout_model.dart';
import 'package:michaelcurranmc/features/home/model/post_model.dart';

class HomeController extends GetxController {
  RxList<Post> posts = <Post>[].obs;
  var isLoading = false.obs;
  final PostWorkoutcontroller workoutController =
      Get.find<PostWorkoutcontroller>();

  @override
  void onInit() {
    super.onInit();
    fetchPosts();
  }

  Future<void> fetchPosts() async {
    try {
      isLoading.value = true;
      final token = await StorageService.token;
      final userId = await StorageService.userId;

      if (token == null || userId == null) {
        Get.snackbar('Error', 'Please sign in to view posts');
        return;
      }

      var headers = {
        'Authorization': 'Bearer $token',
        'Content-Type': 'application/json',
      };
      var url = Uri.parse('https://embody-michaelcurranmc.onrender.com/posts');
      var response = await http.get(url, headers: headers);

      debugPrint('✅ Posts API Response Status: ${response.statusCode}');
      debugPrint('✅ RAW Posts API Response Body: ${response.body}');

      if (response.statusCode == 200) {
        final decoded = jsonDecode(response.body);
        final List<dynamic>? rawList =
            decoded['data']?['posts'] as List<dynamic>?;

        if (rawList != null && rawList.isNotEmpty) {
          posts.clear();
          for (var item in rawList) {
            try {
              final post = Post.fromJson(item as Map<String, dynamic>);
              // Fetch workout if not included in post
              if (post.workout == null && post.workoutId.isNotEmpty) {
                final workout = workoutController.workouts.firstWhereOrNull(
                  (w) => w.id == post.workoutId,
                );
                posts.add(post.copyWith(workout: workout));
              } else {
                posts.add(post);
              }
              debugPrint(
                '✅ Added post: ${post.title} (Workout ID: ${post.workoutId})',
              );
            } catch (e) {
              debugPrint('⚠️ Error parsing post: $e, Item: $item');
            }
          }
          debugPrint('✅ Total posts loaded: ${posts.length}');
        } else {
          posts.clear();
          debugPrint('⚠️ No posts found in API response');
        }
      } else {
        posts.clear();
        debugPrint('⚠️ Failed to fetch posts, Status: ${response.statusCode}');
        Get.snackbar('Error', 'Failed to load posts: ${response.statusCode}');
      }
    } catch (e) {
      posts.clear();
      debugPrint('⚠️ Exception in fetchPosts: $e');
      Get.snackbar('Error', 'Failed to fetch posts: $e');
    } finally {
      isLoading.value = false;
    }
  }
}

extension PostCopyWith on Post {
  Post copyWith({Workout? workout}) {
    return Post(
      id: id,
      title: title,
      content: content,
      caption: caption,
      fileUrl: fileUrl,
      userId: userId,
      workoutId: workoutId,
      workout: workout ?? this.workout,
      createdAt: createdAt,
    );
  }
}
