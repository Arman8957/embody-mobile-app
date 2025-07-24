// lib/features/home/home_workdetails/widget/workout_item.dart

import 'package:flutter/material.dart';

class WorkoutItem extends StatelessWidget {
  final String title;
  final List<String> sets;

  const WorkoutItem({required this.title, required this.sets, super.key});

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
                radius: 16,
                backgroundImage: AssetImage('assets/images/avatarimage.png'),
              ),
              const SizedBox(width: 8),
              Text(
                title,
                style: const TextStyle(
                  fontFamily: 'Manrope',
                  fontWeight: FontWeight.w600,
                  fontSize: 14,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          if (sets.isNotEmpty)
            Container(
              decoration: BoxDecoration(
                color: Colors.transparent,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Column(
                children: [
                  const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 4.0, vertical: 8),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        SizedBox(
                          width: 32,
                          child: Text(
                            'Set',
                            style: TextStyle(
                              fontSize: 12,
                              fontFamily: 'Manrope',
                              color: Color(0XFF71717A),
                            ),
                          ),
                        ),
                        SizedBox(width: 12),
                        Text(
                          'Weight & reps',
                          style: TextStyle(
                            fontSize: 12,
                            fontFamily: 'Manrope',
                            color: Color(0XFF71717A),
                          ),
                        ),
                      ],
                    ),
                  ),
                  for (int i = 0; i < sets.length; i++)
                    Container(
                      color: i.isEven ? Colors.white : const Color(0xFFF4F4F5),
                      padding: const EdgeInsets.symmetric(horizontal: 4.0, vertical: 6),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          SizedBox(
                            width: 32,
                            child: Text(
                              '${i + 1}',
                              style: const TextStyle(fontFamily: 'Manrope'),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Text(
                            sets[i],
                            style: const TextStyle(fontFamily: 'Manrope'),
                          ),
                        ],
                      ),
                    ),
                  const SizedBox(height: 8),
                ],
              ),
            ),
        ],
      ),
    );
  }
}
