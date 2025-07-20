import 'package:flutter/material.dart';
import 'package:get/get.dart';

class InfoTooltipScreen extends StatelessWidget {
  const InfoTooltipScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final w = MediaQuery.of(context).size.width;
    final h = MediaQuery.of(context).size.height;

    return Scaffold(
      backgroundColor: Colors.grey[200],
      body: Padding(
        padding: EdgeInsets.all(w * 0.05),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            _buildCard(
              title: "Why is my date of birth required to use Embody?",
              content:
                  "Your date of birth enables to enhance safety and privacy for younger users. It also helps in placing you in age-group leaderboards and giving more accurate performance analysis. This info is never shared or displayed.",
              w: w,
              onTap: () => Get.toNamed('/basic-info'),
            ),
            SizedBox(height: h * 0.04),
            _buildCard(
              title: "Why provide my gender?",
              content:
                  "We use gender to provide a more fun and fair leaderboard experience. If you choose 'Non-binary' or 'Prefer not to say', you’ll compete in the overall category.",
              w: w,
              onTap: () => Get.toNamed('/basic-info'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCard({
    required String title,
    required String content,
    required double w,
    required VoidCallback onTap,
  }) {
    return Container(
      padding: EdgeInsets.all(w * 0.05),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title,
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: w * 0.045)),
          SizedBox(height: 10),
          Text(content, style: TextStyle(fontSize: w * 0.035)),
          SizedBox(height: 10),
          Align(
            alignment: Alignment.bottomRight,
            child: GestureDetector(
              onTap: onTap,
              child: Text(
                'OK',
                style: TextStyle(
                  color: Colors.green,
                  fontWeight: FontWeight.bold,
                  fontSize: w * 0.04,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
