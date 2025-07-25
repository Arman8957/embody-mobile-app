import 'package:flutter/material.dart';
import 'package:michaelcurranmc/features/home/home_search/widget/workout_card.dart';
import 'package:michaelcurranmc/features/home/home_search/widget/user_card.dart';
import 'package:michaelcurranmc/features/home/home_search/widget/post_card.dart';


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

        //////
        ////// There are three separated files for the cards
        //////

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
