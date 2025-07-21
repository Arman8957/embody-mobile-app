import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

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
              leading: CircleAvatar(
                backgroundImage: NetworkImage('https://your-image-url.jpg'),
              ),
              title: const Text('JaneFisher'),
              subtitle: const Text('Yesterday'),
              trailing: Icon(Icons.verified, color: Colors.blue),
            ),
            const SizedBox(height: 20),
            const Text(
              'Chest + Tris',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            const Text(
              'Overall: A. Pump: A. Stamina: A. Sleep: 9. Calories: 804',
              style: TextStyle(color: Colors.grey),
            ),
            const SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: const [
                _InfoCard(title: 'Exes', value: '4'),
                _InfoCard(title: 'Sets', value: '16'),
                _InfoCard(title: 'Reps', value: '120'),
                _InfoCard(title: 'Duration', value: '60 mins'),
                _InfoCard(title: 'Volume', value: '2.78 KG'),
              ],
            ),
            const SizedBox(height: 20),
            const _WorkoutStep(title: '6 sets Bench Press'),
            const _WorkoutStep(title: '4 sets Chest Dip'),
            const _WorkoutStep(title: '1 sets Triceps Extension (Cable)'),
            const _WorkoutStep(title: '1 sets Single Arm Triceps Pushdown (Cable)'),
            const _WorkoutStep(title: 'Treadmill'),
            const SizedBox(height: 20),
            Center(
              child: Text(
                'See 2 more exercises',
                style: TextStyle(color: Colors.grey.shade600),
              ),
            ),
            const SizedBox(height: 40),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: const [
                _BottomIcon(Icons.thumb_up, '1.3k'),
                _BottomIcon(Icons.comment, '10'),
                _BottomIcon(Icons.bookmark_border, '3'),
              ],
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
        Text(value, style: const TextStyle(fontWeight: FontWeight.bold)),
        Text(title, style: const TextStyle(color: Colors.grey, fontSize: 12)),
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
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        children: [
          const Icon(Icons.fitness_center, size: 20),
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
  final IconData icon;
  final String count;
  const _BottomIcon(this.icon, this.count);

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, size: 20, color: Colors.grey),
        const SizedBox(width: 5),
        Text(count, style: const TextStyle(color: Colors.grey)),
      ],
    );
  }
}
