import 'package:flutter/material.dart';
import 'package:michaelcurranmc/core/utils/constants/icon_path.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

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
              leading: SizedBox(
                width: 48,
                height: 48,
                child: const CircleAvatar(
                  backgroundImage: AssetImage('assets/images/avatarimage.png'),
                ),
              ),
              title: Row(
                children: const [
                  Text(
                    'JaneFisher',
                    style: TextStyle(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  SizedBox(width: 4),
                  Icon(
                    Icons.verified,
                    color: Colors.blue,
                    size: 18,
                  ),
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
              style: TextStyle(fontFamily: 'Manrope', color: Colors.grey, fontSize: 14),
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

            SizedBox(
              height: 300,
              child: PageView(
                controller: _pageController,
                children: [
                  Column(
                    children: const [
                      _WorkoutStep(title: '6 sets Bench Press'),
                      _WorkoutStep(title: '4 sets Chest Dip'),
                      _WorkoutStep(title: '1 sets Triceps Extension (Cable)'),
                      _WorkoutStep(title: '1 sets Single Arm Triceps Pushdown (Cable)'),
                      _WorkoutStep(title: 'Treadmill'),
                    ],
                  ),
                  Column(
                    children: const [
                      _WorkoutStep(title: 'Incline Dumbbell Press'),
                      _WorkoutStep(title: 'Pec Deck Machine'),
                      _WorkoutStep(title: 'Overhead Triceps Extension'),
                      _WorkoutStep(title: 'Cable Fly'),
                      _WorkoutStep(title: 'Rope Pushdown'),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 0),

            Center(
              child: GestureDetector(
                onTap: () {
                  if (_pageController.hasClients) {
                    _pageController.nextPage(
                      duration: const Duration(milliseconds: 300),
                      curve: Curves.easeInOut,
                    );
                  }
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

            const SizedBox(height: 10),

            Padding(
              padding: const EdgeInsets.only(left: 10),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  _BottomIcon(
                    icon: Image.asset(IconPath.react, height: 24, width: 24),
                    count: '1.3k',
                  ),
                  const SizedBox(width: 30),
                  _BottomIcon(
                    icon: Image.asset(IconPath.comment, height: 24, width: 24),
                    count: '10',
                  ),
                  const SizedBox(width: 30),
                  _BottomIcon(
                    icon: Image.asset(IconPath.share, height: 24, width: 24),
                    count: '3',
                  ),
                ],
              ),
            )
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
        Text(value, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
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
          Image.asset(
            'assets/icons/gym.png',
            width: 32,
            height: 32,
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Text(title, style: const TextStyle(fontSize: 16)),
          ),
        ],
      ),
    );
  }
}

class _BottomIcon extends StatelessWidget {
  final Widget icon;
  final String count;

  const _BottomIcon({required this.icon, required this.count, super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        icon,
        const SizedBox(width: 6),
        Text(count, style: const TextStyle(color: Colors.grey)),
      ],
    );
  }
}
