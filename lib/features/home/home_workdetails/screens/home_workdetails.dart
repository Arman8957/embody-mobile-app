import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';

class HomeWorkoutDetails extends StatelessWidget {
  const HomeWorkoutDetails({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Workout Detail',
          style: TextStyle(
            fontFamily: 'Manrope',
            color: Colors.black,
            fontWeight: FontWeight.w600,
          ),
        ),
        centerTitle: true,
        actions: const [
          Padding(
            padding: EdgeInsets.only(right: 16.0),
            child: Icon(Icons.more_vert, color: Colors.black),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ListTile(
              leading: const CircleAvatar(
                backgroundImage: AssetImage('assets/images/avatarimage.png'),
                radius: 24,
              ),
              title: Row(
                children: const [
                  Text('JaneFisher',
                      style: TextStyle(
                        fontFamily: 'Manrope',
                        fontWeight: FontWeight.w600,
                      )),
                  SizedBox(width: 4),
                  Icon(Icons.verified, color: Colors.blue, size: 16),
                ],
              ),
              subtitle: const Text('Yesterday', style: TextStyle(fontFamily: 'Manrope')),
            ),

            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.0),
              child: Text(
                'Chest + Tris',
                style: TextStyle(
                  fontFamily: 'Manrope',
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.0, vertical: 4),
              child: Text(
                'Overall: A. Pump: A. Stamina: A. Sleep: 9. Calories: 804',
                style: TextStyle(
                  fontFamily: 'Manrope',
                  color: Colors.black54,
                ),
              ),
            ),

            const SizedBox(height: 12),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: const [
                  _StatBlock(title: 'Exes', value: '4'),
                  _StatBlock(title: 'Sets', value: '16'),
                  _StatBlock(title: 'Reps', value: '120'),
                  _StatBlock(title: 'Duration', value: '60 mins'),
                  _StatBlock(title: 'Volume', value: '2.78 KG'),
                ],
              ),
            ),

            const SizedBox(height: 12),

            Container(
              height: 260,
              margin: const EdgeInsets.symmetric(horizontal: 16),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                image: const DecorationImage(
                  image: AssetImage('assets/images/image1.png'),
                  fit: BoxFit.cover,
                ),
              ),
            ),

            const SizedBox(height: 12),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 32.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: const [
                  _SocialIcon(icon: Iconsax.heart, label: '1.3k'),
                  _SocialIcon(icon: Iconsax.message, label: '10'),
                  _SocialIcon(icon: Iconsax.send_2, label: '3'),
                ],
              ),
            ),

            const SizedBox(height: 16),

            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.0),
              child: Text('Workout',
                  style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      fontFamily: 'Manrope')),
            ),

            const SizedBox(height: 12),

            // Exercises (you can extract to reusable widget)
            _WorkoutItem(
              title: '6 sets Bench Press',
              sets: ['61.5kg x 12 reps', '8.5kg x 8 reps', '92kg x 12 reps', '102kg x 6 reps'],
            ),
            _WorkoutItem(
              title: '4 sets Chest Dip',
              sets: ['61.5kg x 12 reps', '8.5kg x 8 reps', '92kg x 12 reps', '102kg x 6 reps'],
            ),
            _WorkoutItem(
              title: '1 sets Triceps Extension (Cable)',
              sets: ['61.5kg x 12 reps', '8.5kg x 8 reps', '92kg x 12 reps', '102kg x 6 reps'],
            ),
            _WorkoutItem(
              title: '1 sets Single Arm Triceps Pushdown (Cable)',
              sets: [],
            ),
            _WorkoutItem(
              title: 'Treadmill',
              sets: [],
            ),

            const SizedBox(height: 24),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 0,
        selectedItemColor: Colors.green,
        unselectedItemColor: Colors.grey,
        items: const [
          BottomNavigationBarItem(icon: Icon(Iconsax.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Iconsax.like), label: 'Workout'),
          BottomNavigationBarItem(icon: Icon(Iconsax.add), label: 'Create'),
          BottomNavigationBarItem(icon: Icon(Iconsax.chart), label: 'Progress'),
          BottomNavigationBarItem(icon: Icon(Iconsax.user), label: 'Profile'),

        ],
      ),
    );
  }
}

class _StatBlock extends StatelessWidget {
  final String title;
  final String value;

  const _StatBlock({required this.title, required this.value});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(title,
            style: const TextStyle(
              fontFamily: 'Manrope',
              fontSize: 12,
              color: Colors.black54,
            )),
        const SizedBox(height: 4),
        Text(value,
            style: const TextStyle(
              fontFamily: 'Manrope',
              fontWeight: FontWeight.w700,
            )),
      ],
    );
  }
}

class _SocialIcon extends StatelessWidget {
  final IconData icon;
  final String label;

  const _SocialIcon({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Icon(icon, color: Colors.green, size: 24),
        const SizedBox(height: 4),
        Text(label,
            style: const TextStyle(
              fontFamily: 'Manrope',
              fontSize: 12,
              color: Colors.black87,
            )),
      ],
    );
  }
}

class _WorkoutItem extends StatelessWidget {
  final String title;
  final List<String> sets;

  const _WorkoutItem({required this.title, required this.sets});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const CircleAvatar(
                radius: 14,
                backgroundImage: AssetImage('assets/images/avatarimage.png'),
              ),
              const SizedBox(width: 8),
              Text(
                title,
                style: const TextStyle(
                  fontFamily: 'Manrope',
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          if (sets.isNotEmpty)
            Container(
              decoration: BoxDecoration(
                color: Colors.grey.shade100,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Column(
                children: [
                  const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 12.0, vertical: 8),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text('Set', style: TextStyle(fontWeight: FontWeight.bold)),
                        Text('Weight & reps', style: TextStyle(fontWeight: FontWeight.bold)),
                      ],
                    ),
                  ),
                  for (int i = 0; i < sets.length; i++)
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 4),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text('${i + 1}'),
                          Text(sets[i]),
                        ],
                      ),
                    ),
                  const SizedBox(height: 8),
                ],
              ),
            )
        ],
      ),
    );
  }
}
