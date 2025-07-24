import 'package:flutter/material.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import 'package:michaelcurranmc/features/home/home_workdetails/screen/home_workdetails.dart';



class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final PageController _pageController = PageController();

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _navigateToSeeAll() {
    // Navigate to See All screen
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
                _InfoCard(title: 'Exes', value: '4'),
                _InfoCard(title: 'Sets', value: '16'),
                _InfoCard(title: 'Reps', value: '120'),
                _InfoCard(title: 'Duration', value: '60 mins'),
                _InfoCard(title: 'Volume', value: '2.78 KG'),
              ],
            ),
            const SizedBox(height: 20),
            Container(
              decoration: const BoxDecoration(
                border: Border(
                  top: BorderSide(color: Colors.grey, width: 1),
                  bottom: BorderSide(color: Colors.grey, width: 1),
                ),
              ),
              child: SizedBox(
                height: 300,
                child: PageView(
                  controller: _pageController,
                  children: [
                    Align(
                      alignment: Alignment.topCenter,
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: const [
                          _WorkoutStep(title: '6 sets Bench Press'),
                          _WorkoutStep(title: '4 sets Chest Dip'),
                          _WorkoutStep(title: '1 sets Triceps Extension (Cable)'),
                          _WorkoutStep(
                            title: '1 sets Single Arm Triceps Pushdown (Cable)',
                          ),
                          _WorkoutStep(title: 'Treadmill'),
                        ],
                      ),
                    ),
                    GridView.count(
                      crossAxisCount: 1,
                      shrinkWrap: true,
                      physics: NeverScrollableScrollPhysics(),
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
                        // Add more images or video widgets here
                      ],
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 10),
            Center(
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
            const SizedBox(height: 20),
            Center(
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
                itemBuilder: (context, index) => const _SuggestedUserCard(),
              ),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}

class _InfoCard extends StatelessWidget {
  final String title;
  final String value;
  const _InfoCard({required this.title, required this.value});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(title, style: const TextStyle(color: Colors.grey, fontSize: 12)),
        Text(
          value,
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
        ),
      ],
    );
  }
}

class _WorkoutStep extends StatelessWidget {
  final String title;
  const _WorkoutStep({required this.title});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 20),
      child: Row(
        children: [
          Image.asset('assets/icons/gym.png', width: 32, height: 32),
          const SizedBox(width: 10),
          Expanded(child: Text(title, style: const TextStyle(fontSize: 16))),
        ],
      ),
    );
  }
}

class _SuggestedUserCard extends StatefulWidget {
  const _SuggestedUserCard({super.key});

  @override
  State<_SuggestedUserCard> createState() => _SuggestedUserCardState();
}

class _SuggestedUserCardState extends State<_SuggestedUserCard> {
  bool isFollowing = false;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 140,
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: Colors.grey.shade200),
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            blurRadius: 6,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        children: [
          Align(
            alignment: Alignment.topRight,
            child: GestureDetector(
              onTap: () {},
              child: const Icon(Icons.close, size: 16, color: Colors.grey),
            ),
          ),
          const SizedBox(height: 4),
          const CircleAvatar(
            radius: 22,
            backgroundImage: AssetImage('assets/images/avatarimage.png'),
          ),
          const SizedBox(height: 6),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: const [
              Text(
                'JaneFisher',
                style: TextStyle(fontWeight: FontWeight.w600, fontSize: 13),
              ),
              SizedBox(width: 3),
              Icon(Icons.verified, size: 13, color: Colors.blue),
            ],
          ),
          const SizedBox(height: 2),
          const Text(
            '855 Followers',
            style: TextStyle(fontSize: 11, color: Colors.grey),
          ),
          const Spacer(),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () {
                setState(() => isFollowing = !isFollowing);
              },
              style: ElevatedButton.styleFrom(
                foregroundColor: isFollowing ? Colors.green : Colors.white,
                backgroundColor: isFollowing ? Colors.white : Colors.green,
                side: isFollowing
                    ? const BorderSide(color: Colors.green)
                    : null,
                padding: const EdgeInsets.symmetric(vertical: 6),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(6),
                ),
                textStyle: const TextStyle(fontSize: 13),
              ),
              child: Text(isFollowing ? 'Unfollow' : 'Follow'),
            ),
          ),
        ],
      ),
    );
  }
}
