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
import '../../../../core/utils/constants/icon_path.dart';
import '../../home_workdetails/widget/social_icon.dart';
import 'package:michaelcurranmc/features/home/home_workouts/screen/comment.dart';
import 'package:shimmer/shimmer.dart';
import 'package:michaelcurranmc/features/home/home_workdetails/screen/home_workdetails.dart'; // Import the HomeWorkDetailsPage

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
  int _page = 1;
  bool _isLoadingMore = false;
  bool _hasMorePosts = true;
  String? _errorMessage;

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
    _fetchPosts();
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
            _errorMessage =
                "No authentication token found. Please log in again.";
          });
        }
        return;
      }

      final response = await http.get(
        Uri.parse('$baseurl/posts?take=10&page=$_page'),
        headers: {'Authorization': 'Bearer $token'},
      );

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
          }
        }
      } else if (response.statusCode == 401) {
        // Token expired or invalid
        await StorageService.logoutUser();
        if (mounted) {
          setState(() {
            _errorMessage = "Session expired. Please log in again.";
          });
        }
        // Redirect to login screen after a short delay
        Future.delayed(const Duration(seconds: 2), () {
          if (mounted) {
            Get.offAllNamed('/login');
          }
        });
      } else {
        if (mounted) {
          setState(() {
            _errorMessage =
                "Failed to load posts. Code: ${response.statusCode}";
          });
        }
      }
    } catch (e) {
      debugPrint("Error fetching posts: $e");
      if (mounted) {
        setState(() {
          _errorMessage =
              "Something went wrong. Please check your internet connection.";
        });
      }
    }

    if (mounted) {
      setState(() {
        _isLoadingMore = false;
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
        _page = 1;
        _hasMorePosts = true;
        _errorMessage = null;
      });
    }
    await _fetchPosts();
  }

  @override
  void dispose() {
    _pageController.dispose();
    _scrollController.removeListener(_onScroll);
    _scrollController.dispose();
    super.dispose();
  }

  void _navigateToSeeAll() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) =>
            const Scaffold(body: Center(child: Text('See All Page'))),
      ),
    );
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

  Widget _buildPostWidget(Map<String, dynamic> post) {
    if (post['image_url'] == null || post['image_url'].toString().isEmpty) {
      return const SizedBox.shrink();
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ListTile(
          leading: const CircleAvatar(
            radius: 24,
            backgroundImage: AssetImage('assets/images/avatarimage.png'),
          ),
          title: Row(
            children: [
              Text(
                post['user']['name'] ?? 'Unknown User',
                style: const TextStyle(fontWeight: FontWeight.w600),
              ),
              const SizedBox(width: 4),
              if (post['user']['name']?.startsWith('@') ?? false)
                const Icon(Icons.verified, color: Colors.blue, size: 18),
            ],
          ),
          subtitle: Text(
            _timeAgo(post['created_at'] ?? DateTime.now().toIso8601String()),
          ),
        ),
        const SizedBox(height: 8),
        Text(
          post['title'] ?? 'No Title',
          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 8),
        Text(
          post['content'] ?? 'No Content',
          style: const TextStyle(
            fontFamily: 'Manrope',
            color: Colors.grey,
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
            errorBuilder: (context, error, stackTrace) =>
                const Text('Failed to load image'),
          ),
        ),
        const SizedBox(height: 20),
        Padding(
          padding: const EdgeInsets.only(left: 10.0, right: 8.0),
          child: Row(
            children: [
              SocialIcon(
                iconPath: IconPath.react,
                label: (post['like_count'] ?? 0).toString(),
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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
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
                leading: const CircleAvatar(
                  radius: 24,
                  backgroundImage: AssetImage('assets/images/avatarimage.png'),
                ),
                title: Row(
                  children: const [
                    Text(
                      'JaneFisher',
                      style: TextStyle(fontWeight: FontWeight.w600),
                    ),
                    SizedBox(width: 4),
                    Icon(Icons.verified, color: Colors.blue, size: 18),
                  ],
                ),
                subtitle: const Text('Yesterday'),
              ),
              const SizedBox(height: 8),
              const Text(
                'Chest + Tris',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 10),
              const Text(
                'Overall: A. Pump: A. Stamina: A. Sleep: 9. Calories: 804',
                style: TextStyle(
                  fontFamily: 'Manrope',
                  color: Colors.grey,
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
              // --- PageView example ---
              Container(
                decoration: const BoxDecoration(
                  border: Border(
                    top: BorderSide(color: Color(0xFFD4D4D8), width: 1),
                    bottom: BorderSide(color: Color(0xFFD4D4D8), width: 1),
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
                                title:
                                    '1 sets Single Arm Triceps Pushdown (Cable)',
                              ),
                              const WorkoutStep(title: 'Treadmill'),
                              const SizedBox(height: 0),
                              GestureDetector(
                                onTap: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) =>
                                          const HomeWorkoutDetails(),
                                    ),
                                  );
                                },
                                child: const Text(
                                  'See 2 more exercises',
                                  style: TextStyle(
                                    fontFamily: 'Manrope',
                                    fontWeight: FontWeight.w500,
                                    fontSize: 10,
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
                            activeDotColor: Colors.green,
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
              // Suggested users
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 10),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      'Suggested For You',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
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
                      child: const Text(
                        'See All',
                        style: TextStyle(
                          color: Colors.green,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 10),
              SizedBox(
                height: 200,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  itemCount: 5,
                  padding: const EdgeInsets.symmetric(horizontal: 10),
                  separatorBuilder: (context, index) =>
                      const SizedBox(width: 10),
                  itemBuilder: (context, index) => const SuggestedUserCard(),
                ),
              ),
              const SizedBox(height: 20),
              // --- Posts Section ---
              if (_errorMessage != null)
                Center(
                  child: Padding(
                    padding: const EdgeInsets.all(20.0),
                    child: Text(
                      _errorMessage!,
                      style: const TextStyle(
                        fontFamily: 'Manrope',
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
                    child: const Text(
                      "Loading posts...",
                      style: TextStyle(
                        fontFamily: 'Manrope',
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: Colors.white,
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
                          child: const Text(
                            "Loading more posts...",
                            style: TextStyle(
                              fontFamily: 'Manrope',
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                              color: Colors.white,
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
