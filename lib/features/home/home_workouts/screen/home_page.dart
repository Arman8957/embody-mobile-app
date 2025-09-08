import 'package:flutter/material.dart';
import 'package:michaelcurranmc/features/home/home_workouts/screen/see_all.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import 'package:michaelcurranmc/features/home/home_workouts/widget/suggested_user_card.dart';
import 'package:michaelcurranmc/features/home/home_workouts/widget/workout_step.dart';
import 'package:michaelcurranmc/features/home/home_workouts/widget/info_card.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:michaelcurranmc/core/services/storage_service.dart';
import 'package:michaelcurranmc/core/utils/constants/api_constants.dart';
import 'package:get/get.dart';
import 'package:michaelcurranmc/features/home/home_workouts/model/all_user_model.dart';
import '../../../../core/utils/constants/icon_path.dart';
import '../../home_workdetails/widget/social_icon.dart';
import 'package:michaelcurranmc/features/home/home_workouts/screen/comment.dart';
import 'package:shimmer/shimmer.dart';
import 'package:michaelcurranmc/features/home/home_workdetails/screen/home_workdetails.dart';
import '../../../../core/utils/constants/colors.dart';
import '../../../../core/common/styles/global_text_style.dart';
import '../../../../core/utils/constants/image_path.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final PageController _pageController = PageController();
  int _currentPage = 0;
  final ScrollController _scrollController = ScrollController();
  List<dynamic> _allPosts = [];
  List<User> _suggestedUsers = [];
  int _page = 1;
  bool _isLoadingMore = false;
  bool _hasMorePosts = true;
  String? _errorMessage;
  bool _isLoadingUsers = false;
  String? _userErrorMessage;

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
    _fetchPosts();
    _fetchSuggestedUsers();
    if (Get.arguments != null && Get.arguments['refresh'] == true) {
      _onRefresh();
    }
  }

  Future<void> _fetchPosts() async {
    if (_isLoadingMore) return;

    if (mounted) {
      setState(() {
        _isLoadingMore = true;
        _errorMessage = null;
      });
    }

    try {
      final token = await StorageService.token;
      if (token == null) {
        if (mounted) {
          setState(() {
            _isLoadingMore = false;
            _errorMessage = "No authentication token found. Please log in again.";
          });
          Get.snackbar('Error', 'No authentication token found. Please log in again.');
          Get.offAllNamed('/login');
        }
        return;
      }

      final response = await http.get(
        Uri.parse('$baseurl/posts?take=10&page=$_page'),
        headers: {'Authorization': 'Bearer $token'},
      );

      print('GET posts response: ${response.statusCode} - ${response.body}');

      if (response.statusCode == 200) {
        final json = jsonDecode(response.body);
        final newPosts = json['posts'] as List<dynamic>;

        if (mounted) {
          if (newPosts.isEmpty) {
            setState(() {
              _hasMorePosts = false;
            });
          } else {
            setState(() {
              _allPosts.addAll(newPosts);
              _page++;
            });
            // Fetch like statuses for new posts
            for (var post in newPosts) {
              await _fetchLikeStatus(post);
            }
          }
        }
      } else if (response.statusCode == 401) {
        await StorageService.logoutUser();
        if (mounted) {
          setState(() {
            _errorMessage = "Session expired. Please log in again.";
          });
          Get.snackbar('Error', 'Session expired. Please log in again.');
          Future.delayed(const Duration(seconds: 2), () {
            if (mounted) {
              Get.offAllNamed('/login');
            }
          });
        }
      } else {
        if (mounted) {
          setState(() {
            _errorMessage = "Failed to load posts. Code: ${response.statusCode}";
          });
          Get.snackbar('Error', 'Failed to load posts: ${response.statusCode}');
        }
      }
    } catch (e) {
      debugPrint("Error fetching posts: $e");
      if (mounted) {
        setState(() {
          _errorMessage = "Something went wrong. Please check your internet connection.";
        });
        Get.snackbar('Error', 'Failed to load posts: $e');
      }
    }

    if (mounted) {
      setState(() {
        _isLoadingMore = false;
      });
    }
  }

  Future<void> _fetchSuggestedUsers() async {
    if (_isLoadingUsers) return;

    if (mounted) {
      setState(() {
        _isLoadingUsers = true;
        _userErrorMessage = null;
      });
    }

    try {
      final token = await StorageService.token;
      if (token == null) {
        if (mounted) {
          setState(() {
            _isLoadingUsers = false;
            _userErrorMessage = "No authentication token found. Please log in again.";
          });
          Get.snackbar('Error', 'No authentication token found. Please log in again.');
          Get.offAllNamed('/login');
        }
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
        if (mounted) {
          setState(() {
            _suggestedUsers = welcome.users;
          });
        }
      } else if (response.statusCode == 401) {
        await StorageService.logoutUser();
        if (mounted) {
          setState(() {
            _userErrorMessage = "Session expired. Please log in again.";
          });
          Get.snackbar('Error', 'Session expired. Please log in again.');
          Future.delayed(const Duration(seconds: 2), () {
            if (mounted) {
              Get.offAllNamed('/login');
            }
          });
        }
      } else {
        if (mounted) {
          setState(() {
            _userErrorMessage = "Failed to load users: ${response.statusCode}";
          });
          Get.snackbar('Error', 'Failed to load users: ${response.statusCode}');
        }
      }
    } catch (e) {
      debugPrint("Error fetching users: $e");
      if (mounted) {
        setState(() {
          _userErrorMessage = "Something went wrong. Please check your internet connection.";
        });
        Get.snackbar('Error', 'Failed to load users: $e');
      }
    }

    if (mounted) {
      setState(() {
        _isLoadingUsers = false;
      });
    }
  }

  void _onScroll() {
    if (_scrollController.position.pixels ==
            _scrollController.position.maxScrollExtent &&
        !_isLoadingMore &&
        _hasMorePosts) {
      _fetchPosts();
    }
  }

  Future<void> _onRefresh() async {
    if (mounted) {
      setState(() {
        _allPosts.clear();
        _suggestedUsers.clear();
        _page = 1;
        _hasMorePosts = true;
        _errorMessage = null;
        _userErrorMessage = null;
      });
    }
    await Future.wait([_fetchPosts(), _fetchSuggestedUsers()]);
  }

  @override
  void dispose() {
    _pageController.dispose();
    _scrollController.removeListener(_onScroll);
    _scrollController.dispose();
    super.dispose();
  }

  String _timeAgo(String dateStr) {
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

  // Helper to format like count (e.g., 1300 -> "1.3k")
  String _formatLikeCount(int count) {
    if (count >= 1000) {
      double kCount = count / 1000;
      return '${kCount.toStringAsFixed(kCount.truncateToDouble() == kCount ? 0 : 1)}k';
    }
    return count.toString();
  }

  Widget _buildPostWidget(Map<String, dynamic> post) {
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
                        _getInitials(post['user']['name'] ?? 'Unknown'),
                        style: getTextStyle(
                          color: AppColors.primaryBackground,
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                    ),
                  )
                : Text(
                    _getInitials(post['user']['name'] ?? 'Unknown'),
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
            _timeAgo(post['created_at'] ?? DateTime.now().toIso8601String()),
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
          style: getTextStyle(
            color: AppColors.blackText,
            fontSize: 14,
          ),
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
                label: _formatLikeCount(post['like_count'] ?? 0),
                onTap: () => _likePost(post),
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
                  _onRefresh();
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

  String _getInitials(String name) {
    if (name.trim().isEmpty) return 'U';
    final parts = name.trim().split(' ');
    if (parts.length == 1) return parts[0][0].toUpperCase();
    return (parts[0][0] + (parts.length > 1 ? parts[1][0] : '')).toUpperCase();
  }

  String? _getUserIdFromToken(String token) {
    try {
      final parts = token.split('.');
      if (parts.length != 3) return null;
      var payload = parts[1];
      payload = payload.replaceAll('-', '+').replaceAll('_', '/');
      switch (payload.length % 4) {
        case 2:
          payload += '==';
          break;
        case 3:
          payload += '=';
          break;
      }
      final decoded = base64.decode(payload);
      final jsonStr = utf8.decode(decoded);
      final data = jsonDecode(jsonStr);
      return data['sub'] as String?;
    } catch (e) {
      debugPrint('Error parsing token: $e');
      return null;
    }
  }

  Future<void> _likePost(Map<String, dynamic> post) async {
    final token = await StorageService.token;
    if (token == null) {
      Get.snackbar('Error', 'No authentication token found. Please log in again.');
      return;
    }
    final userId = _getUserIdFromToken(token);
    if (userId == null) {
      Get.snackbar('Error', 'Invalid token. Please log in again.');
      return;
    }

    // Optimistic update: Toggle UI immediately
    final oldLiked = post['liked'] ?? false;
    final oldCount = post['like_count'] ?? 0;
    setState(() {
      post['liked'] = !oldLiked;
      post['like_count'] = oldLiked ? oldCount - 1 : oldCount + 1;
      print('Optimistic update: post[${post['id']}]: liked=${post['liked']}, like_count=${post['like_count']}');
    });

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

      if (response.statusCode == 200) {
        final json = jsonDecode(response.body);
        final data = json['data'];
        final newLikeCount = data['likeCount'] is int ? data['likeCount'] : oldCount;
        if (mounted) {
          setState(() {
            post['liked'] = data['liked'] ?? false;
            post['like_count'] = newLikeCount;
            print('Updated post[${post['id']}]: liked=${post['liked']}, like_count=${post['like_count']}');
            if (newLikeCount == oldCount && data['liked'] != oldLiked) {
              print('Warning: likeCount did not change in API response, using optimistic count');
            }
          });
        }
      } else {
        // Revert optimistic update
        setState(() {
          post['liked'] = oldLiked;
          post['like_count'] = oldCount;
          print('Reverted: post[${post['id']}]: liked=${post['liked']}, like_count=${post['like_count']}');
        });
        Get.snackbar('Error', 'Failed to toggle like: ${response.statusCode}');
        if (response.statusCode == 401) {
          await StorageService.logoutUser();
          Get.offAllNamed('/login');
        }
      }
    } catch (e) {
      // Revert optimistic update
      setState(() {
        post['liked'] = oldLiked;
        post['like_count'] = oldCount;
        print('Reverted on error: post[${post['id']}]: liked=${post['liked']}, like_count=${post['like_count']}');
      });
      debugPrint('Error toggling like: $e');
      Get.snackbar('Error', 'Failed to toggle like. Check your connection.');
    }
  }

  Future<void> _fetchLikeStatus(Map<String, dynamic> post) async {
    final token = await StorageService.token;
    if (token == null) return;

    try {
      final response = await http.get(
        Uri.parse('$baseurl/posts/${post['id']}/like'),
        headers: {'Authorization': 'Bearer $token'},
      );

      print('GET like status response: ${response.statusCode} - ${response.body}');

      if (response.statusCode == 200) {
        final json = jsonDecode(response.body);
        final data = json['data'];
        if (mounted) {
          setState(() {
            post['liked'] = data['liked'] ?? false;
            // Only update like_count if API provides a fresher value
            if (data['likeCount'] is int && data['likeCount'] != post['like_count']) {
              post['like_count'] = data['likeCount'];
              print('Updated like_count from GET /like for post[${post['id']}]: ${post['like_count']}');
            }
            print('Fetched like status for post[${post['id']}]: liked=${post['liked']}, like_count=${post['like_count']}');
          });
        }
      } else if (response.statusCode == 401) {
        await StorageService.logoutUser();
        Get.offAllNamed('/login');
      }
    } catch (e) {
      debugPrint('Error fetching like status: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primaryBackground,
      body: RefreshIndicator(
        onRefresh: _onRefresh,
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(10),
          controller: _scrollController,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // --- Example post (static) ---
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
              const SizedBox(height: 10),
              Text(
                'Overall: A. Pump: A. Stamina: A. Sleep: 9. Calories: 804',
                style: getTextStyle(
                  color: AppColors.blackText,
                  fontSize: 14,
                ),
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
                      controller: _pageController,
                      onPageChanged: (index) {
                        if (mounted) {
                          setState(() {
                            _currentPage = index;
                          });
                        }
                      },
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
                                      builder: (context) => const HomeWorkoutDetails(),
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
                          controller: _pageController,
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
                        _onRefresh();
                      },
                    ),
                    const SizedBox(width: 40),
                    const SocialIcon(iconPath: IconPath.share, label: '3'),
                  ],
                ),
              ),
              const SizedBox(height: 16),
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
                          MaterialPageRoute(
                            builder: (context) => const SeeAllPage(),
                          ),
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
              if (_userErrorMessage != null)
                Center(
                  child: Padding(
                    padding: const EdgeInsets.all(20.0),
                    child: Text(
                      _userErrorMessage!,
                      style: getTextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: Colors.red,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                )
              else if (_isLoadingUsers)
                SizedBox(
                  height: 200,
                  child: Shimmer.fromColors(
                    baseColor: Colors.grey[800]!,
                    highlightColor: Colors.grey[500]!,
                    child: ListView.separated(
                      scrollDirection: Axis.horizontal,
                      itemCount: 5,
                      padding: const EdgeInsets.symmetric(horizontal: 10),
                      separatorBuilder: (context, index) => const SizedBox(width: 10),
                      itemBuilder: (context, index) => Container(
                        width: 150,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                    ),
                  ),
                )
              else
                SizedBox(
                  height: 200,
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    itemCount: _suggestedUsers.length,
                    padding: const EdgeInsets.symmetric(horizontal: 10),
                    separatorBuilder: (context, index) => const SizedBox(width: 10),
                    itemBuilder: (context, index) =>
                        SuggestedUserCard(user: _suggestedUsers[index]),
                  ),
                ),
              const SizedBox(height: 20),
              if (_errorMessage != null)
                Center(
                  child: Padding(
                    padding: const EdgeInsets.all(20.0),
                    child: Text(
                      _errorMessage!,
                      style: getTextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: Colors.red,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                )
              else if (_allPosts.isEmpty && _isLoadingMore)
                Center(
                  child: Shimmer.fromColors(
                    baseColor: Colors.grey[800]!,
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
                )
              else
                ListView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: _allPosts.length + (_isLoadingMore ? 1 : 0),
                  itemBuilder: (context, index) {
                    if (index == _allPosts.length) {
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
                    final post = _allPosts[index];
                    return _buildPostWidget(post);
                  },
                ),
            ],
          ),
        ),
      ),
    );
  }
}
