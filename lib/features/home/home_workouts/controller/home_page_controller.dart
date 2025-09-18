import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:michaelcurranmc/core/services/storage_service.dart';
import 'package:michaelcurranmc/core/utils/constants/api_constants.dart';
import 'package:michaelcurranmc/features/home/home_pagevideo/screen/commentvideosheet.dart';
import 'package:michaelcurranmc/features/home/home_pagevideo/screen/homevideo_plus.dart';
import 'package:michaelcurranmc/features/home/home_workdetails/screen/home_workdetails.dart';
import 'package:michaelcurranmc/features/home/home_workouts/model/all_user_model.dart'
    as all_user_model;
import 'package:michaelcurranmc/features/home/home_workouts/screen/comment.dart';
import 'package:michaelcurranmc/features/home/home_workouts/widget/info_card.dart';
import 'package:michaelcurranmc/features/home/home_workouts/widget/workout_step.dart';
import 'package:michaelcurranmc/features/workout/models/workout_model.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import 'package:video_player/video_player.dart';
import '../../../../core/utils/constants/icon_path.dart';
import '../../home_workdetails/widget/social_icon.dart';
import '../../../../core/utils/constants/colors.dart';
import '../../../../core/common/styles/global_text_style.dart';
import '../../../../core/utils/constants/image_path.dart';

class HomePageController extends GetxController {
  // Controllers
  final PageController pageController = PageController();
  final ScrollController scrollController = ScrollController();

  // State variables
  int currentPage = 0;
  List<Map<String, dynamic>> allPosts = [];
  List<all_user_model.User> suggestedUsers = [];
  String? nextCursorId;
  String? nextCursorCreatedAt;
  bool isLoadingMore = false;
  bool hasMorePosts = true;
  String? errorMessage;
  bool isLoadingUsers = false;
  String? userErrorMessage;
  final Map<String, Workout?> postWorkouts = {}; // Cache for workout data

  @override
  void onInit() {
    super.onInit();
    scrollController.addListener(_onScroll);
    fetchPosts();
    fetchSuggestedUsers();
  }

  @override
  void onClose() {
    pageController.dispose();
    scrollController.removeListener(_onScroll);
    scrollController.dispose();
    super.onClose();
  }

  void onPageChanged(int index) {
    currentPage = index;
    update();
  }

  Future<void> fetchPosts({bool isVideoPage = false}) async {
    if (isLoadingMore) return;

    isLoadingMore = true;
    errorMessage = null;
    update();

    try {
      final token = await StorageService.token;
      if (token == null) {
        isLoadingMore = false;
        errorMessage = "No authentication token found. Please log in again.";
        update();
        Get.snackbar(
          'Error',
          'No authentication token found. Please log in again.',
        );
        Get.offAllNamed('/login');
        return;
      }

      String url = '$baseurl/posts?take=10';
      if (nextCursorId != null && nextCursorCreatedAt != null) {
        url += '&cursorId=$nextCursorId&cursorCreatedAt=$nextCursorCreatedAt';
      }

      final response = await http.get(
        Uri.parse(url),
        headers: {'Authorization': 'Bearer $token'},
      );

      debugPrint(
        'GET posts response: ${response.statusCode} - ${response.body}',
      );

      if (response.statusCode == 200) {
        final json = jsonDecode(response.body);
        final newPosts = (json['posts'] as List<dynamic>)
            .cast<Map<String, dynamic>>();
        final hasNextPage = json['hasNextPage'] as bool? ?? false;
        final nextCursor = json['nextCursor'] as Map<String, dynamic>?;

        if (nextCursor != null) {
          nextCursorId = nextCursor['id'];
          nextCursorCreatedAt = nextCursor['created_at'];
        } else {
          nextCursorId = null;
          nextCursorCreatedAt = null;
        }

        // Filter posts based on media type
        final filteredPosts = isVideoPage
            ? newPosts
                  .where(
                    (post) =>
                        post['video_url'] != null &&
                        post['video_url'].toString().isNotEmpty,
                  )
                  .toList()
            : newPosts
                  .where(
                    (post) =>
                        post['image_url'] != null &&
                        post['image_url'].toString().isNotEmpty,
                  )
                  .toList();

        allPosts.addAll(filteredPosts);

        // Fetch workout data for posts with workout_id
        for (var post in filteredPosts) {
          final workoutId = post['workout_id'];
          if (workoutId != null && workoutId.toString().isNotEmpty) {
            await fetchWorkoutForPost(workoutId, token, post['id']);
          }
        }

        hasMorePosts = hasNextPage;
        update();
      } else if (response.statusCode == 401) {
        await StorageService.logoutUser();
        errorMessage = "Session expired. Please log in again.";
        update();
        Get.snackbar('Error', 'Session expired. Please log in again.');
        Future.delayed(const Duration(seconds: 2), () {
          Get.offAllNamed('/login');
        });
      } else {
        errorMessage = "Failed to load posts. Code: ${response.statusCode}";
        update();
        Get.snackbar('Error', 'Failed to load posts: ${response.statusCode}');
      }
    } catch (e) {
      debugPrint("Error fetching posts: $e");
      errorMessage =
          "Something went wrong. Please check your internet connection.";
      update();
      Get.snackbar('Error', 'Failed to load posts: $e');
    }

    isLoadingMore = false;
    update();
  }

  Future<void> fetchWorkoutForPost(
    String workoutId,
    String token,
    String postId,
  ) async {
    try {
      final response = await http.get(
        Uri.parse('$baseurl/workout/$workoutId'),
        headers: {'Authorization': 'Bearer $token'},
      );

      debugPrint(
        'GET workout/$workoutId response: ${response.statusCode} - ${response.body}',
      );

      if (response.statusCode == 200) {
        final json = jsonDecode(response.body);
        final workoutData = json['data']?['workout'] as Map<String, dynamic>?;
        if (workoutData != null) {
          final workout = Workout.fromJson(workoutData);
          postWorkouts[postId] = workout;
          debugPrint(
            'Fetched workout for post $postId: id=${workout.id}, title=${workout.title}',
          );
        } else {
          postWorkouts[postId] = null;
          debugPrint('No workout data found for workout_id: $workoutId');
        }
      } else {
        postWorkouts[postId] = null;
        debugPrint(
          'Failed to fetch workout $workoutId: ${response.statusCode}',
        );
      }
    } catch (e) {
      postWorkouts[postId] = null;
      debugPrint('Error fetching workout $workoutId: $e');
    }
    update();
  }

  Future<void> fetchSuggestedUsers() async {
    if (isLoadingUsers) return;

    isLoadingUsers = true;
    userErrorMessage = null;
    update();

    try {
      final token = await StorageService.token;
      if (token == null) {
        isLoadingUsers = false;
        userErrorMessage =
            "No authentication token found. Please log in again.";
        update();
        Get.snackbar(
          'Error',
          'No authentication token found. Please log in again.',
        );
        Get.offAllNamed('/login');
        return;
      }

      final response = await http.get(
        Uri.parse('$baseurl/users?skip=0&take=5&sort=lastLoginAt&order=desc'),
        headers: {'Authorization': 'Bearer $token'},
      );

      debugPrint(
        'GET users response: ${response.statusCode} - ${response.body}',
      );

      if (response.statusCode == 200) {
        final json = jsonDecode(response.body);
        final welcome = all_user_model.Welcome.fromJson(json);
        suggestedUsers = welcome.users;
        update();
      } else if (response.statusCode == 401) {
        await StorageService.logoutUser();
        userErrorMessage = "Session expired. Please log in again.";
        update();
        Get.snackbar('Error', 'Session expired. Please log in again.');
        Future.delayed(const Duration(seconds: 2), () {
          Get.offAllNamed('/login');
        });
      } else {
        userErrorMessage = "Failed to load users: ${response.statusCode}";
        update();
        Get.snackbar('Error', 'Failed to load users: ${response.statusCode}');
      }
    } catch (e) {
      debugPrint("Error fetching users: $e");
      userErrorMessage =
          "Something went wrong. Please check your internet connection.";
      update();
      Get.snackbar('Error', 'Failed to load users: $e');
    }

    isLoadingUsers = false;
    update();
  }

  void _onScroll() {
    if (scrollController.position.pixels ==
            scrollController.position.maxScrollExtent &&
        !isLoadingMore &&
        hasMorePosts) {
      fetchPosts();
    }
  }

  Future<void> onRefresh({bool isVideoPage = false}) async {
    allPosts.clear();
    suggestedUsers.clear();
    postWorkouts.clear();
    nextCursorId = null;
    nextCursorCreatedAt = null;
    hasMorePosts = true;
    errorMessage = null;
    userErrorMessage = null;
    update();
    await Future.wait([
      fetchPosts(isVideoPage: isVideoPage),
      fetchSuggestedUsers(),
    ]);
  }

  String timeAgo(String dateStr) {
    final date = DateTime.parse(dateStr);
    final now = DateTime.now();
    final diff = now.difference(date);

    if (diff.inDays > 1) return '${diff.inDays} days ago';
    if (diff.inDays == 1) return 'Yesterday';
    if (diff.inHours > 1) return '${diff.inHours} hours ago';
    if (diff.inHours == 1) return '1 hour ago';
    if (diff.inMinutes > 1) return '${diff.inMinutes} minutes ago';
    if (diff.inMinutes == 1) return '1 minute ago';
    return 'Just now';
  }

  String formatLikeCount(int count) {
    if (count >= 1000) {
      double kCount = count / 1000;
      return '${kCount.toStringAsFixed(kCount.truncateToDouble() == kCount ? 0 : 1)}k';
    }
    return count.toString();
  }

  String getInitials(String name) {
    if (name.trim().isEmpty) return 'U';
    final parts = name.trim().split(' ');
    if (parts.length == 1) return parts[0][0].toUpperCase();
    return (parts[0][0] + (parts.length > 1 ? parts[1][0] : '')).toUpperCase();
  }

  Future<void> likePost(Map<String, dynamic> post) async {
    final token = await StorageService.token;
    final userId = await StorageService.userId;
    if (token == null || userId == null) {
      Get.snackbar('Error', 'Authentication error. Please log in again.');
      Get.offAllNamed('/login');
      return;
    }

    final oldLiked = post['liked'] ?? false;
    final oldCount = post['like_count'] ?? 0;
    post['liked'] = !oldLiked;
    post['like_count'] = oldLiked ? oldCount - 1 : oldCount + 1;
    debugPrint(
      'Optimistic update: post[${post['id']}]: liked=${post['liked']}, like_count=${post['like_count']}',
    );
    update();

    try {
      final response = await http.post(
        Uri.parse('$baseurl/posts/${post['id']}/like'),
        headers: {
          'Authorization': 'Bearer $token',
          'Content-Type': 'application/json',
        },
        body: jsonEncode({'userId': userId}),
      );

      debugPrint(
        'POST like response: ${response.statusCode} - ${response.body}',
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        final json = jsonDecode(response.body);
        final data = json['data'];
        final newLikeCount = data['likeCount'] is int
            ? data['likeCount']
            : oldCount;
        post['liked'] = data['liked'] ?? false;
        post['like_count'] = newLikeCount;
        debugPrint(
          'Updated post[${post['id']}]: liked=${post['liked']}, like_count=${post['like_count']}',
        );
        if (newLikeCount == oldCount && data['liked'] != oldLiked) {
          debugPrint(
            'Warning: likeCount did not change in API response, using optimistic count',
          );
        }
        update();
      } else {
        post['liked'] = oldLiked;
        post['like_count'] = oldCount;
        debugPrint(
          'Reverted: post[${post['id']}]: liked=${post['liked']}, like_count=${post['like_count']}',
        );
        update();
        Get.snackbar('Error', 'Failed to toggle like: ${response.statusCode}');
        if (response.statusCode == 401) {
          await StorageService.logoutUser();
          Get.offAllNamed('/login');
        }
      }
    } catch (e) {
      post['liked'] = oldLiked;
      post['like_count'] = oldCount;
      debugPrint(
        'Reverted on error: post[${post['id']}]: liked=${post['liked']}, like_count=${post['like_count']}',
      );
      update();
      debugPrint('Error toggling like: $e');
      Get.snackbar('Error', 'Failed to toggle like. Check your connection.');
    }
  }

  Widget buildPostWidget(Map<String, dynamic> post, BuildContext context) {
    final hasImage = post['image_url']?.isNotEmpty == true;
    if (!hasImage) {
      return const SizedBox.shrink();
    }

    final workout = postWorkouts[post['id']];
    final hasWorkout = workout != null && workout.exercises.isNotEmpty;
    final pageController = PageController();

    // Calculate workout stats
    int totalExercises = workout?.exercises.length ?? 0;
    int totalSets =
        workout?.exercises.fold(0, (sum, ex) => (sum ?? 0) + ex.sets.length) ??
        0;
    int totalReps = workout?.exercises.fold(
          0,
          (sum, ex) =>
              (sum ?? 0) +
              ex.sets.fold(0, (s, set) => (s ?? 0) + (set.reps ?? 0)),
        ) ??
        0;
    String totalDuration = workout?.exercises
            .fold(
              0,
              (sum, ex) =>
                  (sum ?? 0) +
                  ex.sets.fold(0, (s, set) {
                    final duration = int.tryParse(set.duration ?? '') ?? 0;
                    return (s ?? 0) + duration;
                  }),
            )
            .toString() ??
        '0';
    double totalVolume = workout?.exercises.fold(
          0.0,
          (sum, ex) =>
              (sum ?? 0.0) +
              ex.sets.fold(0.0, (s, set) {
                final weight = (set.weight ?? 0).toDouble();
                final reps = (set.reps ?? 0).toDouble();
                return (s ?? 0.0) + (weight * reps);
              }),
        ) ??
        0.0;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ListTile(
          leading: CircleAvatar(
            radius: 24,
            backgroundColor: AppColors.logoBg,
            child: post['user']['userImageUrl']?.isNotEmpty == true
                ? ClipRRect(
                    borderRadius: BorderRadius.circular(24),
                    child: Image.network(
                      post['user']['userImageUrl'],
                      width: 48,
                      height: 48,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) => Text(
                        getInitials(post['user']['name'] ?? 'Unknown'),
                        style: getTextStyle(
                          color: AppColors.primaryBackground,
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                    ),
                  )
                : Text(
                    getInitials(post['user']['name'] ?? 'Unknown'),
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
                post['user']['name'] ?? 'Unknown User',
                style: getTextStyle(
                  fontWeight: FontWeight.w600,
                  fontSize: 16,
                  color: AppColors.blackColor,
                ),
              ),
              const SizedBox(width: 4),
              if (post['user']['is_premium'] == true)
                Image.asset(ImagePath.check, width: 16, height: 16),
            ],
          ),
          subtitle: Text(
            timeAgo(post['created_at'] ?? DateTime.now().toIso8601String()),
            style: getTextStyle(fontSize: 14, color: AppColors.blackText),
          ),
        ),
        const SizedBox(height: 8),
        Text(
          post['title'] ?? 'No Title',
          style: getTextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: AppColors.blackColor,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          post['content'] ?? 'No Content',
          style: getTextStyle(color: AppColors.blackText, fontSize: 14),
        ),
        const SizedBox(height: 8),
        Text(
          post['caption'] ?? '',
          style: getTextStyle(
            color: AppColors.blackText,
            fontSize: 14,
            fontWeight: FontWeight.w500,
          ),
        ),
        const SizedBox(height: 10),
        if (hasWorkout)
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              InfoCard(title: 'Exes', value: totalExercises.toString()),
              InfoCard(title: 'Sets', value: totalSets.toString()),
              InfoCard(title: 'Reps', value: totalReps.toString()),
              InfoCard(title: 'Duration', value: '$totalDuration mins'),
              InfoCard(
                title: 'Volume',
                value: '${(totalVolume / 1000).toStringAsFixed(2)} KG',
              ),
            ],
          ),
        const SizedBox(height: 20),
        Container(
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
                controller: pageController,
                onPageChanged: (index) => onPageChanged(index),
                children: [
                  if (hasWorkout)
                    Align(
                      alignment: Alignment.topCenter,
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          ...workout!.exercises
                              .take(4)
                              .map(
                                (exercise) => WorkoutStep(
                                  title:
                                      '${exercise.sets.length} sets ${exercise.name}',
                                ),
                              ),
                          if (workout.exercises.length > 4)
                            GestureDetector(
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) =>
                                        HomeWorkoutDetails(workout: workout),
                                  ),
                                );
                              },
                              child: Text(
                                'See ${workout.exercises.length - 4} more exercises',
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
                  ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: Image.network(
                      post['image_url'],
                      fit: BoxFit.cover,
                      width: double.infinity,
                      height: double.infinity,
                      errorBuilder: (context, error, stackTrace) => Text(
                        'Failed to load image',
                        style: getTextStyle(
                          fontSize: 14,
                          color: AppColors.blackText,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              Positioned(
                bottom: 8,
                left: 0,
                right: 0,
                child: Center(
                  child: SmoothPageIndicator(
                    controller: pageController,
                    count: hasWorkout ? 2 : 1,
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
        const SizedBox(height: 20),
        Padding(
          padding: const EdgeInsets.only(left: 10.0, right: 8.0),
          child: Row(
            children: [
              SocialIcon(
                iconPath: IconPath.react,
                label: formatLikeCount(post['like_count'] ?? 0),
                onTap: () => likePost(post),
                isLiked: post['liked'] ?? false,
              ),
              const SizedBox(width: 40),
              SocialIcon(
                iconPath: IconPath.comment,
                label: (post['comment_count'] ?? 0).toString(),
                onTap: () async {
                  await Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => CommentPage(postId: post['id']),
                    ),
                  );
                  onRefresh();
                },
              ),
              const SizedBox(width: 40),
              SocialIcon(
                iconPath: IconPath.share,
                label: '0',
                onTap: () {
                  Get.snackbar('Info', 'Share functionality not implemented');
                },
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        const Divider(),
      ],
    );
  }

  Widget buildVideoPostWidget(
    Map<String, dynamic> post,
    BuildContext context,
    int index,
    VideoPlayerController? videoController,
    bool isInitialized,
  ) {
    final workout = postWorkouts[post['id']];
    final hasWorkout = workout != null && workout.exercises.isNotEmpty;

    // Calculate workout stats
    int totalExercises = workout?.exercises.length ?? 0;
    int totalSets =
        workout?.exercises.fold(0, (sum, ex) => (sum ?? 0) + ex.sets.length) ??
        0;
    int totalReps = workout?.exercises.fold(
          0,
          (sum, ex) =>
              (sum ?? 0) +
              ex.sets.fold(0, (s, set) => (s ?? 0) + (set.reps ?? 0)),
        ) ??
        0;
    String totalDuration = workout?.exercises
            .fold(
              0,
              (sum, ex) =>
                  (sum ?? 0) +
                  ex.sets.fold(0, (s, set) {
                    final duration = int.tryParse(set.duration ?? '') ?? 0;
                    return (s ?? 0) + duration;
                  }),
            )
            .toString() ??
        '0';
    double totalVolume = workout?.exercises.fold(
          0.0,
          (sum, ex) =>
              (sum ?? 0.0) +
              ex.sets.fold(0.0, (s, set) {
                final weight = (set.weight ?? 0).toDouble();
                final reps = (set.reps ?? 0).toDouble();
                return (s ?? 0.0) + (weight * reps);
              }),
        ) ??
        0.0;

    return Stack(
      children: [
        SizedBox.expand(
          child: videoController != null && isInitialized
              ? VideoPlayer(videoController)
              : const Center(child: CircularProgressIndicator()),
        ),
        // Top bar
        const Positioned(
          top: 20,
          left: 16,
          child: Row(
            children: [
              Text(
                'Following',
                style: TextStyle(
                  fontFamily: 'Manrope',
                  color: Colors.white70,
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                ),
              ),
              SizedBox(width: 8),
              Text(
                '|',
                style: TextStyle(
                  fontFamily: 'Manrope',
                  color: Colors.white38,
                  fontSize: 16,
                ),
              ),
              SizedBox(width: 8),
              Text(
                'For You',
                style: TextStyle(
                  fontFamily: 'Manrope',
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
        // Action buttons (right side)
        Positioned(
          right: 16,
          bottom: 120,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              CircleAvatar(
                backgroundImage:
                    post['user']['userImageUrl']?.isNotEmpty == true
                    ? NetworkImage(post['user']['userImageUrl'])
                    : const AssetImage('assets/images/avatarimage.png')
                          as ImageProvider,
                radius: 26,
              ),
              const SizedBox(height: 24),
              Column(
                children: [
                  GestureDetector(
                    onTap: () => likePost(post),
                    child: Image.asset(
                      post['liked'] == true
                          ? IconPath.videoafterlike
                          : 'assets/icons/likevideo.png',
                      width: 32,
                      height: 32,
                      color: post['liked'] == true ? Colors.red : null,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    formatLikeCount(post['like_count'] ?? 0),
                    style: const TextStyle(
                      fontFamily: 'Manrope',
                      color: Colors.white,
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              GestureDetector(
                onTap: () {
                  showModalBottomSheet(
                    context: context,
                    isScrollControlled: true,
                    backgroundColor: Colors.transparent,
                    builder: (context) =>
                        CommentVideoBottomSheet(postId: post['id']),
                  );
                },
                child: Column(
                  children: [
                    Image.asset(
                      'assets/icons/commentvideo.png',
                      width: 32,
                      height: 32,
                    ),
                    const SizedBox(height: 6),
                    Text(
                      (post['comment_count'] ?? 0).toString(),
                      style: const TextStyle(
                        fontFamily: 'Manrope',
                        color: Colors.white,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              Column(
                children: [
                  Image.asset(
                    'assets/icons/sharevideo.png',
                    width: 32,
                    height: 32,
                  ),
                  const SizedBox(height: 6),
                  Text(
                    '0',
                    style: const TextStyle(
                      fontFamily: 'Manrope',
                      color: Colors.white,
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        // Bottom info
        Positioned(
          left: 16,
          bottom: 36,
          right: 90,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (hasWorkout)
                Container(
                  width: 259,
                  height: 60,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 8,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            workout!.title ?? 'Workout',
                            style: const TextStyle(
                              fontFamily: 'Manrope',
                              fontWeight: FontWeight.w600,
                              fontSize: 14,
                              color: Colors.black,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Row(
                            children: [
                              const Text(
                                'Time ',
                                style: TextStyle(
                                  fontFamily: 'Manrope',
                                  fontSize: 12,
                                  color: Colors.black54,
                                ),
                              ),
                              Text(
                                '$totalDuration mins',
                                style: const TextStyle(
                                  fontFamily: 'Manrope',
                                  fontWeight: FontWeight.w600,
                                  fontSize: 12,
                                  color: Colors.black,
                                ),
                              ),
                              const SizedBox(width: 8),
                              const Text(
                                'Volume ',
                                style: TextStyle(
                                  fontFamily: 'Manrope',
                                  fontSize: 12,
                                  color: Colors.black54,
                                ),
                              ),
                              Text(
                                '${(totalVolume / 1000).toStringAsFixed(2)} KG',
                                style: const TextStyle(
                                  fontFamily: 'Manrope',
                                  fontWeight: FontWeight.w600,
                                  fontSize: 12,
                                  color: Colors.black,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                      Align(
                        alignment: AlignmentDirectional.topCenter,
                        child: GestureDetector(
                          onTap: () {
                            showModalBottomSheet(
                              context: context,
                              isScrollControlled: true,
                              shape: const RoundedRectangleBorder(
                                borderRadius: BorderRadius.vertical(
                                  top: Radius.circular(24),
                                ),
                              ),
                              backgroundColor: Colors.transparent,
                              builder: (context) =>
                                  HomeVideoPlus(workout: workout),
                            );
                          },
                          child: const Icon(
                            Icons.add,
                            size: 16,
                            color: Colors.green,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              const SizedBox(height: 8),
              Row(
                children: [
                  Text(
                    post['user']['name'] ?? 'Unknown',
                    style: const TextStyle(
                      fontFamily: 'Manrope',
                      fontWeight: FontWeight.w600,
                      fontSize: 16,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(width: 4),
                  if (post['user']['is_premium'] == true)
                    const Icon(
                      Icons.verified,
                      color: Colors.blueAccent,
                      size: 16,
                    ),
                ],
              ),
              const SizedBox(height: 4),
              Text(
                post['caption'] ?? post['content'] ?? '',
                style: const TextStyle(
                  fontFamily: 'Manrope',
                  fontSize: 14,
                  color: Colors.white,
                ),
              ),
              if (post['tags'] != null && post['tags'].toString().isNotEmpty)
                Padding(
                  padding: const EdgeInsets.only(top: 4),
                  child: Text(
                    post['tags'],
                    style: const TextStyle(
                      fontFamily: 'Manrope',
                      fontSize: 14,
                      color: Colors.greenAccent,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
            ],
          ),
        ),
      ],
    );
  }
}
