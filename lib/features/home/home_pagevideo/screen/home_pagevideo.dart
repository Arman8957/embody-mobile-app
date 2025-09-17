import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:michaelcurranmc/core/utils/constants/icon_path.dart';
import 'package:michaelcurranmc/features/home/home_pagevideo/screen/video_shimmer.dart';
import 'package:michaelcurranmc/features/home/home_workouts/controller/home_page_controller.dart';
import 'package:video_player/video_player.dart';
const String baseurl = 'https://embody-michaelcurranmc.onrender.com';

class HomePageVideo extends StatefulWidget {
  const HomePageVideo({super.key});

  @override
  State<HomePageVideo> createState() => _HomePageVideoState();
}

class _HomePageVideoState extends State<HomePageVideo> {
  late HomePageController controller;
  late PageController _pageController;
  final Map<int, VideoPlayerController> _videoControllers = {};
  int _currentPageIndex = 0;
  late Future<void> _initializeVideos;

  @override
  void initState() {
    super.initState();
    controller = Get.put(HomePageController());
    _pageController = PageController();
    _initializeVideos = _loadVideos();
    _pageController.addListener(_pageScrollListener);
  }

  Future<void> _loadVideos() async {
    try {
      await controller.onRefresh(isVideoPage: true);
      for (int i = 0; i < controller.allPosts.length; i++) {
        await _initializeVideoController(i);
      }
    } catch (e) {
      debugPrint('Failed to load videos: $e');
      rethrow;
    }
  }

  Future<void> _initializeVideoController(int index) async {
    if (_videoControllers.containsKey(index)) return;

    final post = controller.allPosts[index];
    final videoUrl = post['video_url'] as String?;
    if (videoUrl == null || videoUrl.isEmpty) return;

    final videoController = VideoPlayerController.networkUrl(
      Uri.parse(videoUrl),
    )..setLooping(true);
    _videoControllers[index] = videoController;
    await videoController.initialize();
    if (_currentPageIndex == index && mounted) {
      videoController.play();
    }
    if (mounted) {
      setState(() {});
    }
  }

  void _pageScrollListener() {
    if (!_pageController.hasClients) return;
    int nextPageIndex = _pageController.page!.round();

    if (nextPageIndex != _currentPageIndex) {
      _videoControllers[_currentPageIndex]?.pause();
      if (!_isNearby(nextPageIndex, _currentPageIndex)) {
        _videoControllers.remove(_currentPageIndex)?.dispose();
      }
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

  Future<void> _onRefresh() async {
    _videoControllers.forEach((_, controller) => controller.dispose());
    _videoControllers.clear();
    await _loadVideos();
  }

  @override
  void dispose() {
    _videoControllers.forEach((_, controller) => controller.dispose());
    _pageController.removeListener(_pageScrollListener);
    _pageController.dispose();
    Get.delete<HomePageController>();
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
            return const VideoShimmer();
          } else if (snapshot.hasError) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text(
                    "⚠️ Check your internet connection or Login again..!!",
                    style: TextStyle(
                      fontFamily: 'Manrope',
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: Colors.white,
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
            return GetBuilder<HomePageController>(
              builder: (controller) {
                if (controller.allPosts.isEmpty) {
                  return const Center(
                    child: Text(
                      "No videos available",
                      style: TextStyle(
                        fontFamily: 'Manrope',
                        color: Colors.white,
                        fontSize: 16,
                      ),
                    ),
                  );
                }
                return RefreshIndicator(
                  onRefresh: _onRefresh,
                  child: PageView.builder(
                    controller: _pageController,
                    scrollDirection: Axis.vertical,
                    itemCount: controller.allPosts.length,
                    itemBuilder: (context, index) {
                      final post = controller.allPosts[index];
                      final videoController = _videoControllers[index];
                      final isInitialized =
                          videoController != null &&
                          videoController.value.isInitialized;
                      return controller.buildVideoPostWidget(
                        post,
                        context,
                        index,
                        videoController,
                        isInitialized,
                      );
                    },
                  ),
                );
              },
            );
          }
        },
      ),
    );
  }
}
