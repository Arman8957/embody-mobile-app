
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:michaelcurranmc/core/utils/constants/colors.dart';
import 'package:michaelcurranmc/features/workout/controllers/workoutstate_controller.dart';
import 'package:michaelcurranmc/features/workout/models/workout_model.dart' as api; // <-- correct model

import 'package:michaelcurranmc/features/workout/workout_services/workout_service.dart';

class PlanSummery extends StatefulWidget {
  final String workoutid; // pass the ID only
  const PlanSummery({super.key, required this.workoutid});

  @override
  // ignore: library_private_types_in_public_api
  _PlanSummeryState createState() => _PlanSummeryState();
}

class _PlanSummeryState extends State<PlanSummery> {
  final WorkoutStatsController stats = Get.put(WorkoutStatsController());
  final WorkoutService workoutService = Get.put(WorkoutService());

  api.Workout? _workout;
  bool _loading = true;
  String? _error;

  bool _addToPlan = false, _saveAsTemplate = false;

  @override
  void initState() {
    super.initState();
    debugPrint("PlanSummery initState with workoutid: ${widget.workoutid}");
    workoutService.getWorkoutById(widget.workoutid);
  }

  // Future<void> _fetch() async {
  //   try {
  //     final w = await workoutService.getWorkoutById(widget.workoutid);
  //     if (!mounted) return;
  //     setState(() {
  //       _workout = w;
  //       _loading = false;
  //     });
  //   } catch (e) {
  //     if (!mounted) return;
  //     setState(() {
  //       _error = 'Failed to load workout';
  //       _loading = false;
  //     });
  //   }
  // }

  String _formatDate(dynamic createdAt) {
    DateTime? dt;
    if (createdAt is DateTime) dt = createdAt;
    if (createdAt is String) dt = DateTime.tryParse(createdAt);
    dt ??= DateTime.now();
    return DateFormat('EEEE, MMM d, yyyy').format(dt);
  }

  String _formatDurationMins(int total) {
    // Your stats controller sums int.tryParse(duration). If that's seconds, convert to minutes.
    // If your API already stores minutes, just show it directly. Here we assume it's minutes.
    return '$total mins';
  }

  Widget _stat(String value, String label) => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              FittedBox(
                child: Text(
                  value,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    color: Colors.black87,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 4),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              Text(label, style: const TextStyle(fontSize: 12, color: Colors.black54)),
            ],
          ),
        ],
      );

  Widget _checkbox(String text, bool value, Function(bool?) onChanged) => Row(
        children: [
          Container(
            height: MediaQuery.of(context).size.height * 0.02,
            width: MediaQuery.of(context).size.height * 0.02,
            decoration: BoxDecoration(
              border: Border.all(
                color: AppColors.checkboxColor,
                width: 2,
              ),
              borderRadius: BorderRadius.circular(4),
            ),
            child: Checkbox(
              value: value,
              onChanged: onChanged,
              checkColor: AppColors.checkboxColor,
              activeColor: AppColors.primaryBackground,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
              side: BorderSide.none,
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(left: 8.0),
            child: Text(
              text,
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w500,
                color: Colors.black87,
              ),
            ),
          ),
        ],
      );

  @override
  Widget build(BuildContext context) {
    if (_loading) {
      return const Dialog(
        backgroundColor: Colors.transparent,
        child: Center(child: CircularProgressIndicator()),
      );
    }

    if (_error != null || _workout == null) {
      return Dialog(
        backgroundColor: Colors.transparent,
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.error_outline, color: Colors.red, size: 32),
              const SizedBox(height: 12),
              Text(_error ?? 'Workout not found', style: const TextStyle(fontWeight: FontWeight.w600)),
              const SizedBox(height: 8),
              Text('ID: ${widget.workoutid}', style: const TextStyle(color: Colors.black54)),
              const SizedBox(height: 16),
              TextButton(onPressed: () => Navigator.pop(context), child: const Text('Close')),
            ],
          ),
        ),
      );
    }

    final w = _workout!; // safe now
    final s = stats.getAllStats(w);

    return Dialog(
      backgroundColor: Colors.transparent,
      child: SingleChildScrollView(
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Plan Summary:',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                      color: Colors.black87,
                    ),
                  ),
                  GestureDetector(
                    onTap: () => Navigator.pop(context),
                    child: const Icon(Icons.close, size: 24, color: Colors.black54),
                  ),
                ],
              ),

              const SizedBox(height: 24),

              // Success icon
              Container(
                width: 46,
                height: 46,
                decoration: const BoxDecoration(
                  color: AppColors.orrengecontainer,
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.check, color: Colors.white, size: 32),
              ),

              const SizedBox(height: 16),

              const Text(
                'Plan Created',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                "You're all set! Here's a quick summary of this workout.",
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 14, color: Colors.black54),
              ),

              const SizedBox(height: 24),

              // Workout details card
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: AppColors.cardColor,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: AppColors.greenbutton),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Flexible(
                          child: Text(
                            w.title,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                              color: Colors.black87,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        Text(
                          _formatDate(w.createdAt),
                          style: const TextStyle(fontSize: 12, color: Colors.black54),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        _stat('${s.totalExercises}', 'Exes'),
                        _stat('${s.totalSets}', 'Sets'),
                        _stat('${s.totalReps}', 'Reps'),
                        _stat(_formatDurationMins(s.totalDuration), 'Duration'),
                        _stat('${s.totalVolume} KG', 'Volume'),
                      ],
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 20),

              // Checkboxes
              _checkbox(
                'Add to Plan',
                _addToPlan,
                (value) => setState(() => _addToPlan = value ?? false),
              ),

              const SizedBox(height: 16),

              _checkbox(
                'Save As A Template',
                _saveAsTemplate,
                (value) => setState(() => _saveAsTemplate = value ?? false),
              ),

              const SizedBox(height: 24),

              // Share button
              SizedBox(
                width: double.infinity,
                height: 48,
                child: ElevatedButton(
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Workout shared!')),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.orrengecontainer,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    elevation: 0,
                  ),
                  child: const Text(
                    'Share',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

}

