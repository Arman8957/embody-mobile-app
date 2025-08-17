import 'package:flutter/material.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import 'package:michaelcurranmc/features/home/home_workdetails/screen/home_workdetails.dart';
import 'package:michaelcurranmc/features/home/home_workouts/widget/suggested_user_card.dart';
import 'package:michaelcurranmc/features/home/home_workouts/widget/workout_step.dart';
import 'package:michaelcurranmc/features/home/home_workouts/widget/info_card.dart';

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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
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
                            WorkoutStep(title: '1 sets Triceps Extension (Cable)'),
                            WorkoutStep(title: '1 sets Single Arm Triceps Pushdown (Cable)'),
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

                  // Conditional visibility of "See 2 more exercises"
                  if (_currentPage == 0)
                    Positioned(
                      bottom: 32,
                      left: 0,
                      right: 0,
                      child: Center(
                        child: GestureDetector(
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => const HomeWorkoutDetails(),
                              ),
                            );
                          },
                          child: Text(
                            'See 2 more exercises',
                            style: TextStyle(
                              color: Colors.grey.shade600,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                      ),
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
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  const SocialIcon(
                    
                    iconPath: IconPath.react, label: '1.3k'),
                  const SizedBox(width: 40),
                  SocialIcon(
                    
                    iconPath: IconPath.comment,
                    label: '10',
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const CommentPage(), // 👈 Make sure this is a valid widget
                        ),
                      );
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
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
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
                separatorBuilder: (context, index) => const SizedBox(width: 10),
                itemBuilder: (context, index) => const SuggestedUserCard(),
              ),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}
