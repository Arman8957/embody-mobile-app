import 'package:flutter/material.dart';

class PersonalRecords extends StatelessWidget {
  const PersonalRecords({super.key});

  final List<Map<String, String>> records = const [
    {
      "title": "Bench Press",
      "value": "50 KG",
      "date": "Tuesday, May 27, 2025"
    },
    {
      "title": "Squat",
      "value": "50 KG",
      "date": "Tuesday, May 27, 2025"
    },
    {
      "title": "Deadlift",
      "value": "50 KG",
      "date": "Tuesday, May 27, 2025"
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          " Personal Records",
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 16,
          ),
        ),
        const SizedBox(height: 8),
        ...records.map((rec) {
          return Container(
            width: 343,
            height: 68,
            margin: const EdgeInsets.only(bottom: 8),
            padding: const EdgeInsets.symmetric(horizontal: 12),
            decoration: BoxDecoration(
              color: Colors.grey[50],
              border: Border.all(color: Colors.grey[300]!),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      rec['title']!,
                      style: const TextStyle(fontWeight: FontWeight.w600),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      rec['date']!,
                      style: const TextStyle(fontSize: 12, color: Colors.grey),
                    ),
                  ],
                ),
                Row(
                  children: [
                    Text(
                      rec['value']!,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF2CBD50),
                      ),
                    ),
                    const SizedBox(width: 6),
                    const Text(
                      "(1 rep)",
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                        color: Colors.grey,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          );
        }),
      ],
    );
  }
}
