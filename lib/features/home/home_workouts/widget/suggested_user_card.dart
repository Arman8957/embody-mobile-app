import 'package:flutter/material.dart';

class SuggestedUserCard extends StatefulWidget {
  const SuggestedUserCard({super.key});

  @override
  State<SuggestedUserCard> createState() => _SuggestedUserCardState();
}

class _SuggestedUserCardState extends State<SuggestedUserCard> {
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
