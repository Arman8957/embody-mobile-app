import 'package:flutter/material.dart';
import 'package:youtube_player_flutter/youtube_player_flutter.dart';
import 'package:michaelcurranmc/core/utils/constants/icon_path.dart';
import 'commentvideosheet.dart';
import 'homevideo_plus.dart';

class HomePageVideo extends StatefulWidget {
  const HomePageVideo({super.key});

  @override
  State<HomePageVideo> createState() => _HomePageVideoState();
}

class _HomePageVideoState extends State<HomePageVideo> {
  final List<Map<String, dynamic>> videoData = [
    {
      'video_id': 'gNrhEse-yrg',
      'avatar': 'assets/images/avatarimage.png',
      'likes': '1.3M',
      'comments': '10.7M',
      'shares': '30.9K',
      'username': 'JaneFisher',
      'caption': 'Locked in a house together ....',
      'tags': '#time #fyp #quarantine',
    },
    {
      'video_id': 'us8a-veW-Lk',
      'avatar': 'assets/images/avatarimage.png',
      'likes': '530K',
      'comments': '2.3M',
      'shares': '12.5K',
      'username': 'JohnDoe',
      'caption': 'The grind never stops 💪',
      'tags': '#motivation #workout #life',
    },
  ];

  final Set<int> likedIndexes = {};
  late PageController _pageController;
  late List<YoutubePlayerController> _videoControllers;
  int _currentPageIndex = 0;

  @override
  void initState() {
    super.initState();
    _pageController = PageController();
    _videoControllers = videoData.map((data) {
      return YoutubePlayerController(
        initialVideoId: data['video_id'],
        flags: const YoutubePlayerFlags(
          mute: false,
          autoPlay: false,
          disableDragSeek: false,
          loop: true,
          isLive: false,
          forceHD: false,
        ),
      );
    }).toList();

    // Play the first video on initial load
    if (_videoControllers.isNotEmpty) {
      _videoControllers[0].play();
    }

    _pageController.addListener(() {
      int nextPageIndex = _pageController.page!.round();
      if (nextPageIndex != _currentPageIndex) {
        // Pause the video on the old page
        _videoControllers[_currentPageIndex].pause();
        // Play the video on the new page
        _videoControllers[nextPageIndex].play();
        setState(() {
          _currentPageIndex = nextPageIndex;
        });
      }
    });
  }

  @override
  void dispose() {
    for (var controller in _videoControllers) {
      controller.dispose();
    }
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: PageView.builder(
        controller: _pageController,
        scrollDirection: Axis.vertical,
        itemCount: videoData.length,
        itemBuilder: (context, index) {
          final data = videoData[index];
          final isLiked = likedIndexes.contains(index);

          return Stack(
            children: [
              // Background Video Player
              // Use SizedBox.expand to make the video fill the entire screen
              SizedBox.expand(
                child: YoutubePlayer(
                  controller: _videoControllers[index],
                  showVideoProgressIndicator: false,
                  thumbnail: Container(color: Colors.black),
                  onReady: () {
                    // This is a good place for any post-initialization logic
                  },
                ),
              ),

              // Top Tabs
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

              // Right side icons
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
                          onTap: () {
                            setState(() {
                              if (isLiked) {
                                likedIndexes.remove(index);
                              } else {
                                likedIndexes.add(index);
                              }
                            });
                          },
                          child: Image.asset(
                            isLiked
                                ? IconPath.videoafterlike
                                : 'assets/icons/likevideo.png',
                            width: 32,
                            height: 32,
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
                          builder: (context) => const CommentVideoBottomSheet(),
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

              // Bottom Video Info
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
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: const [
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
                                  builder: (context) => const HomeVideoPlus(),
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
                    Text(
                      data['tags'],
                      style: const TextStyle(
                        fontFamily: 'Manrope',
                        fontSize: 14,
                        color: Colors.white,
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
}
