// lib/features/home/home_workouts/screen/home_page.dart
import 'package:flutter/material.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import 'package:michaelcurranmc/features/home/home_workdetails/screen/home_workdetails.dart';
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

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final PageController _pageController = PageController();
  int _currentPage = 0;
  late Future<List<dynamic>> _postsFuture;

  @override
  void initState() {
    super.initState();
    _postsFuture = _fetchPosts();
    // Check for refresh argument from navigation
    if (Get.arguments != null && Get.arguments['refresh'] == true) {
      _onRefresh();
    }
  }

  Future<List<dynamic>> _fetchPosts() async {
    final token = await StorageService.token;
    if (token == null) {
      throw Exception('No authentication token found');
    }

    final response = await http.get(
      Uri.parse('$baseurl/posts?take=20'),
      headers: {'Authorization': 'Bearer $token'},
    );

    if (response.statusCode == 200) {
      final json = jsonDecode(response.body);
      debugPrint('API Response: ${response.body}');
      return json['posts'] as List<dynamic>;
    } else {
      throw Exception('Failed to load posts: ${response.statusCode}');
    }
  }

  Future<void> _onRefresh() async {
    setState(() {
      _postsFuture = _fetchPosts();
    });
  }

  @override
  void dispose() {
    _pageController.dispose();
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

    if (diff.inDays > 1) {
      return '${diff.inDays} days ago';
    } else if (diff.inDays == 1) {
      return 'Yesterday';
    } else if (diff.inHours > 1) {
      return '${diff.inHours} hours ago';
    } else if (diff.inHours == 1) {
      return '1 hour ago';
    } else if (diff.inMinutes > 1) {
      return '${diff.inMinutes} minutes ago';
    } else if (diff.inMinutes == 1) {
      return '1 minute ago';
    } else {
      return 'Just now';
    }
  }

  Widget _buildPostWidget(Map<String, dynamic> post) {
    debugPrint(
      'Post Data: title=${post['title']}, content=${post['content']}, caption=${post['caption']}',
    );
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
        if (post['image_url'] != null)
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
        if (post['video_url'] != null)
          const Text('Video content available (implement video player here)'),
        if (post['caption'] != null && post['caption'].toString().isNotEmpty)
          Padding(
            padding: const EdgeInsets.only(top: 10),
            child: Text(
              post['caption'],
              style: const TextStyle(
                color: Colors.blue,
                fontSize: 14,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        const SizedBox(height: 20),
        Padding(
          padding: const EdgeInsets.only(left: 10.0, right: 8.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.start,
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
                  _onRefresh(); // Refresh to update comment count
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
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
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
                        setState(() {
                          _currentPage = index;
                        });
                      },
                      children: [
                        Align(
                          alignment: Alignment.topCenter,
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: const [
                              WorkoutStep(title: '6 sets Bench Press'),
                              WorkoutStep(title: '4 sets Chest Dip'),
                              WorkoutStep(
                                title: '1 sets Triceps Extension (Cable)',
                              ),
                              WorkoutStep(
                                title:
                                    '1 sets Single Arm Triceps Pushdown (Cable)',
                              ),
                              WorkoutStep(title: 'Treadmill'),
                              SizedBox(height: 30),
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
                    if (_currentPage == 0)
                      // Positioned(
                      //   bottom: 32,
                      //   left: 0,
                      //   right: 0,
                      //   child: Center(
                      //     child: GestureDetector(
                      //       onTap: () {
                      //         Navigator.push(
                      //           context,
                      //           MaterialPageRoute(
                      //             builder: (_) => const HomeWorkoutDetails(),
                      //           ),
                      //         );
                      //       },
                      //       child: Text(
                      //         'See 2 more exercises',
                      //         style: TextStyle(
                      //           color: Colors.grey.shade600,
                      //           fontWeight: FontWeight.w500,
                      //         ),
                      //       ),
                      //     ),
                      //   ),
                      // ),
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
                  mainAxisAlignment: MainAxisAlignment.start,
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
                        _onRefresh(); // Refresh to update comment count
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
                    const Text(
                      'Suggested For You',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                    GestureDetector(
                      onTap: _navigateToSeeAll,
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
              FutureBuilder<List<dynamic>>(
                future: _postsFuture,
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return const Center(child: CircularProgressIndicator());
                  } else if (snapshot.hasError) {
                    return Text('Error: ${snapshot.error}');
                  } else if (snapshot.hasData && snapshot.data!.isNotEmpty) {
                    final posts = snapshot.data!;
                    return ListView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: posts.length,
                      itemBuilder: (context, index) {
                        final post = posts[index];
                        return _buildPostWidget(post);
                      },
                    );
                  } else {
                    return const Text('No posts available');
                  }
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
