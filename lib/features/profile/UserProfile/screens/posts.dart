import 'package:flutter/material.dart';
import 'package:michaelcurranmc/features/profile/widget/posts_card.dart';

class Posts extends StatelessWidget {
  Posts({super.key});
  // Dummy list of posts
  final List<Map<String, String>> posts = [
    {
      'date': '4 May, 2025',
      'content': 'America is a great Country',
      'hashtags': '#hashtag #hashtag',
      'likes': '1.2k',
      'comments': '25',
      'shares': '123',
      'views': '12k',
      'imagePath': 'assets/images/gympost.jpg', // Replace with your image path
    },
    {
      'date': '15 May, 2025',
      'content': 'Fitness is Life',
      'hashtags': '#fitness #motivation',
      'likes': '800',
      'comments': '30',
      'shares': '200',
      'views': '20k',
      'imagePath': 'assets/images/gympost.jpg', // Replace with your image path
    },
    // Add more posts if needed
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              itemCount: posts.length,
              itemBuilder: (context, index) => Posts_card(
                date: posts[index]['date']!,
                title: posts[index]['content']!,
                hashtag: posts[index]['hashtags']!,
                likes: posts[index]['likes']!,
                comments: posts[index]['comments']!,
                views: posts[index]['views']!,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
