import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:michaelcurranmc/features/workout/models/workout_model.dart';

class HomeVideoPlus extends StatelessWidget {
  final Workout workout;
  const HomeVideoPlus({super.key, required this.workout});

  @override
  Widget build(BuildContext context) {
    // Calculate workout stats
    int totalExercises = workout.exercises.length;
    int totalSets =
        workout.exercises.fold(0, (sum, ex) => sum + ex.sets.length);
    int totalReps = workout.exercises.fold(
      0,
      (sum, ex) => sum + ex.sets.fold(0, (s, set) => s + set.reps),
    );
    int totalDurationSeconds = workout.exercises.fold(
      0,
      (sum, ex) =>
          sum +
          ex.sets.fold(
            0,
            (s, set) => s + (int.tryParse(set.duration) ?? 0),
          ),
    );
    int totalDurationMins = (totalDurationSeconds / 60).ceil();

    double totalVolume = workout.exercises.fold(
      0.0,
      (sum, ex) =>
          sum +
          ex.sets.fold(
            0.0,
            (s, set) => s + (set.weight * set.reps),
          ),
    );

    String formattedDate = 'Date unavailable';
    try {
      if (workout.createdAt.isNotEmpty) {
        final dateTime = DateTime.parse(workout.createdAt);
        formattedDate = DateFormat('EEEE, MMMM d, yyyy').format(dateTime);
      }
    } catch (e) {
      // Fallback for unexpected date format
      formattedDate = workout.createdAt.split('T').first;
    }

    return Scaffold(
      backgroundColor: Colors.black.withOpacity(0.5),
      body: Center(
        child: Container(
          width: 330,
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Top Row (Title & Close Icon)
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Workout Summary:',
                    style: TextStyle(
                      fontFamily: 'Manrope',
                      fontWeight: FontWeight.w500,
                      fontSize: 14,
                      color: Color(0xFF71717A),
                    ),
                  ),
                  GestureDetector(
                    onTap: () => Navigator.of(context).pop(),
                    child: const Icon(Icons.close),
                  ),
                ],
              ),
              const SizedBox(height: 12),

              // Workout Card
              Container(
                decoration: BoxDecoration(
                  color: const Color(0xFFEFFCF5),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: const Color(0xFFB5E2D4)),
                ),
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      workout.title,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      formattedDate,
                      style: const TextStyle(fontSize: 14, color: Colors.grey),
                    ),
                    const SizedBox(height: 12),

                    // Info Row
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        _SummaryItem(
                          title: totalExercises.toString(),
                          label: 'Exes',
                        ),
                        _SummaryItem(
                          title: totalSets.toString(),
                          label: 'Sets',
                        ),
                        _SummaryItem(
                          title: totalReps.toString(),
                          label: 'Reps',
                        ),
                        _SummaryItem(
                          title: '$totalDurationMins mins',
                          label: 'Duration',
                        ),
                        _SummaryItem(
                          title: '${(totalVolume / 1000).toStringAsFixed(2)} KG',
                          label: 'Volume',
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),

              // Add to My Plans Button
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF23C167),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                    padding: const EdgeInsets.symmetric(vertical: 14),
                  ),
                  icon: const Icon(Icons.add, color: Colors.white, size: 14),
                  label: const Text(
                    'Add To My Plans',
                    style: TextStyle(color: Colors.white, fontSize: 14),
                  ),
                  onPressed: () {
                    // handle action
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _SummaryItem extends StatelessWidget {
  final String title;
  final String label;

  const _SummaryItem({required this.title, required this.label});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          title,
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
        ),
        const SizedBox(height: 4),
        Text(label, style: const TextStyle(color: Colors.grey, fontSize: 14)),
      ],
    );
  }
}
