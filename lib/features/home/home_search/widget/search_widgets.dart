import 'package:flutter/material.dart';


typedef RemoveFromHistoryCallback = void Function(int index);
typedef SubmitSearchCallback = void Function(String query);

class SearchSuggestions extends StatelessWidget {
  final List<String> searchHistory;
  final RemoveFromHistoryCallback onRemove;
  final SubmitSearchCallback onSubmit;
  final TextEditingController controller;

  const SearchSuggestions({
    super.key,
    required this.searchHistory,
    required this.onRemove,
    required this.onSubmit,
    required this.controller,
  });

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: searchHistory.length,
      itemBuilder: (context, index) {
        final item = searchHistory[index];
        return ListTile(
          leading: const Icon(Icons.access_time, size: 20),
          title: Text(item),
          trailing: IconButton(
            icon: const Icon(Icons.close),
            onPressed: () => onRemove(index),
          ),
          onTap: () {
            controller.text = item;
            onSubmit(item);
          },
        );
      },
    );
  }
}

// -------------------------------------------------
// 🔍 Search Results Tab View
// -------------------------------------------------
class SearchResults extends StatelessWidget {
  final String query;
  final String type;

  const SearchResults({super.key, required this.query, required this.type});

  @override
  Widget build(BuildContext context) {
    if (type == "Posts") {
      return GridView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: 2,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          mainAxisSpacing: 16,
          crossAxisSpacing: 16,
          childAspectRatio: 0.7,
        ),
        itemBuilder: (context, index) => const PostCard(),
      );
    } else if (type == "Users") {
      return ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: 2,
        itemBuilder: (context, index) => const UserCard(),
      );
    } else {
      return ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: 4,
        itemBuilder: (context, index) => const WorkoutCard(),
      );
    }
  }
}

// -------------------------------------------------
// 🖼 Post Card
// -------------------------------------------------
class PostCard extends StatelessWidget {
  const PostCard({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 164,
      height: 320,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(12),
        clipBehavior: Clip.antiAlias,
        child: Stack(
          children: [
            // Background image
            Image.asset(
              'assets/images/gymimage.png',
              fit: BoxFit.cover,
              width: double.infinity,
              height: double.infinity,
            ),
            // Overlay at bottom
            Positioned(
              bottom: 0,
              left: 0,
              right: 0,
              child: Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      Colors.black.withOpacity(0.6),
                      Colors.transparent
                    ],
                    begin: Alignment.bottomCenter,
                    end: Alignment.topCenter,
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Text(
                      "Locked in a house together time...",
                      style: TextStyle(color: Colors.white, fontSize: 12),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 4),
                    const Text(
                      "Feb 13",
                      style: TextStyle(color: Colors.white60, fontSize: 10),
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: const [
                        CircleAvatar(
                          radius: 10,
                          backgroundImage:
                          AssetImage('assets/icons/gym.png'),
                        ),
                        SizedBox(width: 6),
                        Text(
                          "JaneFisher",
                          style: TextStyle(
                              color: Colors.white, fontSize: 10),
                        ),
                        SizedBox(width: 4),
                        Icon(Icons.verified,
                            color: Colors.blue, size: 12),
                        Spacer(),
                        Icon(Icons.favorite_border,
                            color: Colors.white, size: 14),
                        SizedBox(width: 4),
                        Text(
                          "12k",
                          style: TextStyle(
                              color: Colors.white, fontSize: 10),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
// -------------------------------------------------
// 👤 User Card
// -------------------------------------------------
class UserCard extends StatelessWidget {
  const UserCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        color: Colors.grey.shade100,
      ),
      child: Row(
        children: [
          const CircleAvatar(
            radius: 24,
            backgroundImage: AssetImage('assets/images/gymimage.png'),
          ),
          const SizedBox(width: 12),
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text("JaneFisher", style: TextStyle(fontWeight: FontWeight.w600)),
                    SizedBox(width: 4),
                    Icon(Icons.verified, color: Colors.blue, size: 16),
                  ],
                ),
                SizedBox(height: 4),
                Text("855 Friends • 28 Workouts", style: TextStyle(fontSize: 12, color: Colors.grey)),
              ],
            ),
          ),
          ElevatedButton(
            onPressed: () {},
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.green,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            ),
            child: const Text("Follow", style: TextStyle(color: Colors.white)),
          )
        ],
      ),
    );
  }
}

// -------------------------------------------------
// 🏋 Workout Card
// -------------------------------------------------
class WorkoutCard extends StatelessWidget {
  const WorkoutCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 16),
      decoration: BoxDecoration(
        color: Colors.grey.shade100,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: Row(
        children: [
          const Icon(Icons.fitness_center, size: 28),
          const SizedBox(width: 12),
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("Full Body Strength", style: TextStyle(fontWeight: FontWeight.w600)),
                SizedBox(height: 4),
                Text("Created By @jamesfisher", style: TextStyle(fontSize: 12, color: Colors.grey)),
                SizedBox(height: 4),
                Text("2 exes, 5 sets, 120 reps", style: TextStyle(fontSize: 12, color: Colors.grey)),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Icon(Icons.add_circle_outline, color: Colors.black),
              SizedBox(height: 4),
              Text("Duration: 60 mins", style: TextStyle(fontSize: 12, color: Colors.blue)),
            ],
          ),
        ],
      ),
    );
  }
}
