import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';
import 'package:michaelcurranmc/core/utils/constants/icon_path.dart';
import 'commentvideosheet.dart';
import 'homevideo_plus.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:michaelcurranmc/core/services/storage_service.dart';
import 'package:shimmer/shimmer.dart';

const String baseurl = 'https://embody-michaelcurranmc.onrender.com';

class HomePageVideo extends StatefulWidget {
  const HomePageVideo({super.key});

  @override
  State<HomePageVideo> createState() => _HomePageVideoState();
}

class _HomePageVideoState extends State<HomePageVideo> {
  List<Map<String, dynamic>> videoData = [];
  late PageController _pageController;
  final Map<int, VideoPlayerController> _videoControllers = {};
  int _currentPageIndex = 0;
  late Future<void> _initializeVideos;
  final Set<int> likedIndexes = {};

  @override
  void initState() {
    super.initState();
    _pageController = PageController();
    _initializeVideos = _loadVideos();
    _pageController.addListener(_pageScrollListener);
  }

  Future<void> _loadVideos({bool preservePlayback = false}) async {
    try {
      final posts = await _fetchPosts();
      final videoPosts = posts
          .where(
            (p) =>
                p['video_url'] != null && p['video_url'].toString().isNotEmpty,
          )
          .toList();

      setState(() {
        videoData = videoPosts.map((post) {
          return {
            'id': post['id'],
            'video_url': post['video_url'],
            'avatar': 'assets/images/avatarimage.png',
            'likes': _formatNumber(post['like_count'] ?? 0),
            'like_count': post['like_count'] ?? 0,
            'liked': post['liked'] ?? false,
            'comments': _formatNumber(post['comment_count'] ?? 0),
            'shares': '0',
            'username': post['user']['name'] ?? 'Unknown',
            'caption': post['caption'] ?? post['content'] ?? '',
            'tags': post['tags'] ?? '',
            'is_video': true,
          };
        }).toList();

        likedIndexes.clear();
        for (int i = 0; i < videoData.length; i++) {
          if (videoData[i]['liked'] == true) {
            likedIndexes.add(i);
          }
        }
      });
      // Dispose controllers that are no longer needed
      _videoControllers.keys.toList().forEach((index) {
        if (index >= videoData.length) {
          _videoControllers.remove(index)?.dispose();
        }
      });
    } catch (e) {
      debugPrint('Failed to load videos: $e');
      rethrow;
    }
  }

  Future<void> _initializeVideoController(int index) async {
    if (_videoControllers.containsKey(index)) return;

    final controller = VideoPlayerController.networkUrl(
      Uri.parse(videoData[index]['video_url'] as String),
    )..setLooping(true);

    _videoControllers[index] = controller;
    await controller.initialize();
    if (_currentPageIndex == index) {
      controller.play();
    }
    if (mounted) {
      setState(() {});
    }
  }

  void _pageScrollListener() {
    if (!_pageController.hasClients) return;
    int nextPageIndex = _pageController.page!.round();

    if (nextPageIndex != _currentPageIndex) {
      // Pause current video
      _videoControllers[_currentPageIndex]?.pause();

      // Dispose controller of video that is now out of sight
      if (!_isNearby(nextPageIndex, _currentPageIndex)) {
        _videoControllers.remove(_currentPageIndex)?.dispose();
      }

      // Initialize and play new video
      _initializeVideoController(nextPageIndex).then((_) {
        _videoControllers[nextPageIndex]?.play();
      });

      setState(() {
        _currentPageIndex = nextPageIndex;
      });
    }
  }

  bool _isNearby(int currentIndex, int targetIndex) {
    return (currentIndex - targetIndex).abs() <= 1;
  }

  Future<void> _likeVideo(int index) async {
    final postId = videoData[index]['id'];
    final token = await StorageService.token;
    final userId = await StorageService.userId;
    if (token == null || userId == null) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Authentication error. Please log in again.'),
          ),
        );
        Navigator.pushNamed(context, '/login');
      }
      return;
    }

    final oldLiked = videoData[index]['liked'] ?? false;
    final oldCount = videoData[index]['like_count'] ?? 0;
    setState(() {
      videoData[index]['liked'] = !oldLiked;
      videoData[index]['like_count'] = oldLiked ? oldCount - 1 : oldCount + 1;
      videoData[index]['likes'] = _formatNumber(videoData[index]['like_count']);
      if (videoData[index]['liked']) {
        likedIndexes.add(index);
      } else {
        likedIndexes.remove(index);
      }
    });

    try {
      final response = await http.post(
        Uri.parse('$baseurl/posts/$postId/like'),
        headers: {
          'Authorization': 'Bearer $token',
          'Content-Type': 'application/json',
        },
        body: jsonEncode({'userId': userId}),
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        final json = jsonDecode(response.body);
        final data = json['data'] ?? json;
        final newLikeCount =
            data['like_count'] ?? data['likeCount'] ?? oldCount;
        if (mounted) {
          setState(() {
            videoData[index]['liked'] = data['liked'] ?? false;
            videoData[index]['like_count'] = newLikeCount;
            videoData[index]['likes'] = _formatNumber(newLikeCount);
            if (videoData[index]['liked']) {
              likedIndexes.add(index);
            } else {
              likedIndexes.remove(index);
            }
          });
        }
      } else {
        _revertOptimisticUpdate(index, oldLiked, oldCount);
      }
    } catch (e) {
      _revertOptimisticUpdate(index, oldLiked, oldCount);
    }
  }

  void _revertOptimisticUpdate(int index, bool oldLiked, int oldCount) {
    if (mounted) {
      setState(() {
        videoData[index]['liked'] = oldLiked;
        videoData[index]['like_count'] = oldCount;
        videoData[index]['likes'] = _formatNumber(oldCount);
        if (oldLiked) {
          likedIndexes.add(index);
        } else {
          likedIndexes.remove(index);
        }
      });
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Failed to toggle like. Check your connection.'),
        ),
      );
    }
  }

  String _formatNumber(int num) {
    if (num >= 1000000) return '${(num / 1000000).toStringAsFixed(1)}M';
    if (num >= 1000) return '${(num / 1000).toStringAsFixed(1)}K';
    return num.toString();
  }

  Future<List<dynamic>> _fetchPosts() async {
    final token = await StorageService.token;
    if (token == null) {
      throw Exception('No authentication token found');
    }

    final response = await http.get(
      Uri.parse('$baseurl/posts?take=50'),
      headers: {'Authorization': 'Bearer $token'},
    );

    if (response.statusCode == 200) {
      final json = jsonDecode(response.body);
      return json['posts'] as List<dynamic>;
    } else {
      throw Exception('Failed to load posts: ${response.statusCode}');
    }
  }

  Future<void> _onRefresh() async {
    await _loadVideos();
  }

  @override
  void dispose() {
    for (var controller in _videoControllers.values) {
      controller.dispose();
    }
    _pageController.removeListener(_pageScrollListener);
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: FutureBuilder<void>(
        future: _initializeVideos,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(
              child: Shimmer.fromColors(
                baseColor: Colors.grey[800]!,
                highlightColor: Colors.grey[500]!,
                child: Container(
                  width: double.infinity,
                  height: double.infinity,
                  color: Colors.black,
                  alignment: Alignment.center,
                  child: const Text(
                    "⏳ Loading videos...",
                    style: TextStyle(
                      fontFamily: 'Manrope',
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            );
          } else if (snapshot.hasError) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Shimmer.fromColors(
                    baseColor: Colors.grey[800]!,
                    highlightColor: Colors.grey[500]!,
                    child: const Text(
                      "⚠️ Check your internet connection or Login again..!!",
                      style: TextStyle(
                        fontFamily: 'Manrope',
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: Colors.white,
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.green,
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    onPressed: () {
                      setState(() {
                        _initializeVideos = _loadVideos();
                      });
                    },
                    icon: const Icon(Icons.refresh),
                    label: const Text("Retry"),
                  ),
                ],
              ),
            );
          } else {
            if (videoData.isEmpty) {
              return const Center(
                child: Text(
                  "No videos available",
                  style: TextStyle(color: Colors.white),
                ),
              );
            }
            return RefreshIndicator(
              onRefresh: _onRefresh,
              child: PageView.builder(
                controller: _pageController,
                scrollDirection: Axis.vertical,
                itemCount: videoData.length,
                itemBuilder: (context, index) {
                  final data = videoData[index];
                  final isLiked = likedIndexes.contains(index);

                  _initializeVideoController(index);
                  final VideoPlayerController? videoController =
                      _videoControllers[index];

                  return Stack(
                    children: [
                      SizedBox.expand(
                        child:
                            videoController != null &&
                                videoController.value.isInitialized
                            ? VideoPlayer(videoController)
                            : Shimmer.fromColors(
                                baseColor: Colors.grey[800]!,
                                highlightColor: Colors.grey[500]!,
                                child: Container(color: Colors.black),
                              ),
                      ),
                      // ===== TOP BAR =====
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
                      // ===== ACTION BUTTONS (RIGHT SIDE) =====
                      Positioned(
                        right: 16,
                        bottom: 120,
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            CircleAvatar(
                              backgroundImage: AssetImage(data['avatar']),
                              radius: 26,
                            ),
                            const SizedBox(height: 24),
                            Column(
                              children: [
                                GestureDetector(
                                  onTap: () => _likeVideo(index),
                                  child: Image.asset(
                                    isLiked
                                        ? IconPath.videoafterlike
                                        : 'assets/icons/likevideo.png',
                                    width: 32,
                                    height: 32,
                                    color: isLiked ? Colors.red : null,
                                  ),
                                ),
                                const SizedBox(height: 6),
                                Text(
                                  data['likes'],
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
                                  builder: (context) => CommentVideoBottomSheet(
                                    postId: data['id'],
                                  ),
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
                                    data['comments'],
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
                                  data['shares'],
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
                      // ===== BOTTOM INFO =====
                      Positioned(
                        left: 16,
                        bottom: 36,
                        right: 90,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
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
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Text(
                                        'Morning Workout',
                                        style: TextStyle(
                                          fontFamily: 'Manrope',
                                          fontWeight: FontWeight.w600,
                                          fontSize: 14,
                                          color: Colors.black,
                                        ),
                                      ),
                                      SizedBox(height: 4),
                                      Row(
                                        children: [
                                          Text(
                                            'Time ',
                                            style: TextStyle(
                                              fontFamily: 'Manrope',
                                              fontSize: 12,
                                              color: Colors.black54,
                                            ),
                                          ),
                                          Text(
                                            '60 mins',
                                            style: TextStyle(
                                              fontFamily: 'Manrope',
                                              fontWeight: FontWeight.w600,
                                              fontSize: 12,
                                              color: Colors.black,
                                            ),
                                          ),
                                          SizedBox(width: 8),
                                          Text(
                                            'Volume ',
                                            style: TextStyle(
                                              fontFamily: 'Manrope',
                                              fontSize: 12,
                                              color: Colors.black54,
                                            ),
                                          ),
                                          Text(
                                            '2.78 KG',
                                            style: TextStyle(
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
                                              const HomeVideoPlus(),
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
                                  data['username'],
                                  style: const TextStyle(
                                    fontFamily: 'Manrope',
                                    fontWeight: FontWeight.w600,
                                    fontSize: 16,
                                    color: Colors.white,
                                  ),
                                ),
                                const SizedBox(width: 4),
                                const Icon(
                                  Icons.verified,
                                  color: Colors.blueAccent,
                                  size: 16,
                                ),
                              ],
                            ),
                            const SizedBox(height: 4),
                            Text(
                              data['caption'],
                              style: const TextStyle(
                                fontFamily: 'Manrope',
                                fontSize: 14,
                                color: Colors.white,
                              ),
                            ),
                            if (data['tags'] != null &&
                                data['tags'].toString().isNotEmpty)
                              Padding(
                                padding: const EdgeInsets.only(top: 4),
                                child: Text(
                                  data['tags'],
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
                },
              ),
            );
          }
        },
      ),
    );
  }
}
