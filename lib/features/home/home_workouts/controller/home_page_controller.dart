import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:michaelcurranmc/core/services/storage_service.dart';
import 'package:michaelcurranmc/core/utils/constants/api_constants.dart';
import 'package:michaelcurranmc/features/home/home_workouts/model/all_user_model.dart';
import 'package:michaelcurranmc/features/home/home_workouts/screen/comment.dart';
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
  List<dynamic> allPosts = [];
  List<User> suggestedUsers = [];
  String? nextCursorId;
  String? nextCursorCreatedAt;
  bool isLoadingMore = false;
  bool hasMorePosts = true;
  String? errorMessage;
  bool isLoadingUsers = false;
  String? userErrorMessage;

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

  Future<void> fetchPosts() async {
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

      print('GET posts response: ${response.statusCode} - ${response.body}');

      if (response.statusCode == 200) {
        final json = jsonDecode(response.body);
        final newPosts = json['posts'] as List<dynamic>;
        final hasNextPage = json['hasNextPage'] as bool? ?? false;
        final nextCursor = json['nextCursor'] as Map<String, dynamic>?;

        if (nextCursor != null) {
          nextCursorId = nextCursor['id'];
          nextCursorCreatedAt = nextCursor['created_at'];
        } else {
          nextCursorId = null;
          nextCursorCreatedAt = null;
        }

        allPosts.addAll(newPosts);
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

      print('GET users response: ${response.statusCode} - ${response.body}');

      if (response.statusCode == 200) {
        final json = jsonDecode(response.body);
        final welcome = Welcome.fromJson(json);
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

  Future<void> onRefresh() async {
    allPosts.clear();
    suggestedUsers.clear();
    nextCursorId = null;
    nextCursorCreatedAt = null;
    hasMorePosts = true;
    errorMessage = null;
    userErrorMessage = null;
    update();
    await Future.wait([fetchPosts(), fetchSuggestedUsers()]);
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

    // Optimistic update: Toggle UI immediately
    final oldLiked = post['liked'] ?? false;
    final oldCount = post['like_count'] ?? 0;
    post['liked'] = !oldLiked;
    post['like_count'] = oldLiked ? oldCount - 1 : oldCount + 1;
    print(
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

      print('POST like response: ${response.statusCode} - ${response.body}');

      if (response.statusCode == 200 || response.statusCode == 201) {
        final json = jsonDecode(response.body);
        final data = json['data'];
        final newLikeCount = data['likeCount'] is int
            ? data['likeCount']
            : oldCount;
        post['liked'] = data['liked'] ?? false;
        post['like_count'] = newLikeCount;
        print(
          'Updated post[${post['id']}]: liked=${post['liked']}, like_count=${post['like_count']}',
        );
        if (newLikeCount == oldCount && data['liked'] != oldLiked) {
          print(
            'Warning: likeCount did not change in API response, using optimistic count',
          );
        }
        update();
      } else {
        // Revert optimistic update
        post['liked'] = oldLiked;
        post['like_count'] = oldCount;
        print(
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
      // Revert optimistic update
      post['liked'] = oldLiked;
      post['like_count'] = oldCount;
      print(
        'Reverted on error: post[${post['id']}]: liked=${post['liked']}, like_count=${post['like_count']}',
      );
      update();
      debugPrint('Error toggling like: $e');
      Get.snackbar('Error', 'Failed to toggle like. Check your connection.');
    }
  }

  Widget buildPostWidget(Map<String, dynamic> post, BuildContext context) {
    if (post['image_url'] == null || post['image_url'].toString().isEmpty) {
      return const SizedBox.shrink();
    }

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
        const SizedBox(height: 10),
        ClipRRect(
          borderRadius: BorderRadius.circular(12),
          child: Image.network(
            post['image_url'],
            fit: BoxFit.cover,
            width: double.infinity,
            height: 200,
            errorBuilder: (context, error, stackTrace) => Text(
              'Failed to load image',
              style: getTextStyle(fontSize: 14, color: AppColors.blackText),
            ),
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
              const SocialIcon(iconPath: IconPath.share, label: '0'),
            ],
          ),
        ),
        const SizedBox(height: 16),
        const Divider(),
      ],
    );
  }
}
