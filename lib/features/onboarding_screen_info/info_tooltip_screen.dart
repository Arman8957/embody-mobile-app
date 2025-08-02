import 'package:flutter/material.dart';
import 'package:get/get.dart';

class InfoTooltipScreen extends StatelessWidget {
  const InfoTooltipScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[200],
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final w = constraints.maxWidth;
            final h = constraints.maxHeight;

            return SingleChildScrollView(
              child: Padding(
                padding: EdgeInsets.all(w * 0.05),
                child: ConstrainedBox(
                  constraints: BoxConstraints(minHeight: h - 100), // Adjust minHeight to center content and allow scrolling
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      _buildCard(
                        w, // Pass width for responsiveness
                        title: "Why is my date of birth required to use Embody?",
                        content:
                        "Your date of birth enables to enhance safety and privacy for younger users. It also helps in placing you in age-group leaderboards and giving more accurate performance analysis. This info is never shared or displayed.",
                        onTap: () => Get.toNamed('/basic-info'),
                      ),
                      SizedBox(height: h * 0.04),
                      _buildCard(
                        w, // Pass width for responsiveness
                        title: "Why provide my gender?",
                        content:
                        "We use gender to provide a more fun and fair leaderboard experience. If you choose 'Non-binary' or 'Prefer not to say', you’ll compete in the overall category.",
                        onTap: () => Get.toNamed('/basic-info'),
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildCard(
      double width, {
        required String title,
        required String content,
        required VoidCallback onTap,
      }) {
    return Container(
      width: width * 0.9,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 16,
            ),
          ),
          const SizedBox(height: 10),
          Text(
            content,
            style: const TextStyle(
              fontSize: 14,
            ),
          ),
          const SizedBox(height: 10),
          Align(
            alignment: Alignment.bottomRight,
            child: GestureDetector(
              onTap: onTap,
              child: const Text(
                'OK',
                style: TextStyle(
                  color: Colors.green,
                  fontWeight: FontWeight.bold,
                  fontSize: 14,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}