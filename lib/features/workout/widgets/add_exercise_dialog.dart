import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:michaelcurranmc/core/utils/constants/colors.dart';
import 'package:michaelcurranmc/features/workout/controllers/exercisse_list_controller.dart';
import 'package:michaelcurranmc/features/workout/workout_services/workout_service.dart';

class AddExerciseDialog extends StatelessWidget {
  AddExerciseDialog({super.key});

  final ExerciseListController controller = Get.find();
  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    final nameController = TextEditingController();
    final distanceController = TextEditingController();
    final durationController = TextEditingController();
    final repsController = TextEditingController();
    String selectedType = controller.exerciseTypes.first;
    String selectedUnit = controller.exerciseMeasurements.first;
    final WorkoutService workoutService = Get.put(WorkoutService());

    return AlertDialog(
      backgroundColor: Colors.white,
      title: const Text('Add New Exercise'),
      content: StatefulBuilder(
        builder: (context, setState) {
          return Form(
            key: _formKey,
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  TextFormField(
                    controller: nameController,
                    decoration: const InputDecoration(
                      labelText: 'Exercise Name',
                      border: OutlineInputBorder(),
                      hintText: 'e.g., Test Exercise',
                    ),
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return 'Please enter an exercise name';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 16),
                  DropdownButtonFormField<String>(
                    dropdownColor: Colors.white,
                    value: selectedType,
                    decoration: const InputDecoration(
                      labelText: 'Exercise Type',
                      border: OutlineInputBorder(),
                    ),
                    items: controller.exerciseTypes
                        .map(
                          (type) => DropdownMenuItem(
                            value: type,
                            child: Text(
                              type.replaceAll('_', ' ').toUpperCase(),
                            ),
                          ),
                        )
                        .toList(),
                    onChanged: (value) => setState(
                      () => selectedType =
                          value ?? controller.exerciseTypes.first,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: TextFormField(
                          controller: distanceController,
                          keyboardType: TextInputType.number,
                          decoration: InputDecoration(
                            labelText: selectedUnit == 'KM'
                                ? 'Distance (km)'
                                : 'Weight (Kg)',
                            border: OutlineInputBorder(),
                            hintText: '0',
                          ),
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: DropdownButtonFormField<String>(
                          dropdownColor: Colors.white,
                          focusColor: AppColors.greenbutton,
                          value: selectedUnit,
                          decoration: const InputDecoration(
                            labelText: 'Unit',
                            border: OutlineInputBorder(),
                          ),
                          items: controller.exerciseMeasurements
                              .map(
                                (unit) => DropdownMenuItem(
                                  value: unit,
                                  child: Text(unit.toUpperCase()),
                                ),
                              )
                              .toList(),
                          onChanged: (value) => selectedUnit =
                              value ?? controller.exerciseMeasurements.first,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  TextFormField(
                    controller: repsController,
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(
                      labelText: 'Reps',
                      border: OutlineInputBorder(),
                      hintText: '00',
                    ),
                  ),
                  const SizedBox(height: 16),
                  TextFormField(
                    controller: durationController,
                    decoration: const InputDecoration(
                      labelText: 'Duration (HH:MM:SS)',
                      border: OutlineInputBorder(),
                      hintText: '00:00:00',
                    ),
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return null; // Duration is optional
                      }
                      return null;
                    },
                  ),
                ],
              ),
            ),
          );
        },
      ),
      actions: [
        TextButton(onPressed: () => Get.back(), child: const Text('Cancel')),
     ElevatedButton(
  onPressed: () async {
    if (_formKey.currentState?.validate() ?? false) {
      // Show loading
      Get.snackbar("Posting", "Please wait...");

      final result = await workoutService.createWorkout(
        title: "Workout Title",
        description: "Workout Description",
        exercises: [
          {
            "name": nameController.text.trim(),
            "type": selectedType,
            "sets": [
              {
                "setNumber": 1, // you can make this dynamic if needed
                "distanceKm": selectedUnit == "KM"
                    ? int.tryParse(distanceController.text) ?? 0
                    : 0,
                "weightKg": selectedUnit == "KG"
                    ? int.tryParse(distanceController.text) ?? 0
                    : 0,
                "reps": int.tryParse(repsController.text) ?? 0,
                "duration": durationController.text.trim().isEmpty
                    ? "00:00:00"
                    : durationController.text.trim(),
              }
            ]
          }
        ],
      );

      if (result["success"]) {
        Get.back(); // close dialog
        Get.snackbar("Success", "Workout added successfully!");
      } else {
        Get.snackbar("Error", result["message"] ?? "Failed to add workout");
      }
    }
  },
  style: ElevatedButton.styleFrom(
    backgroundColor: Colors.blue,
    foregroundColor: Colors.white,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(12),
    ),
    padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 20),
  ),
  child: const Text(
    'Add Exercise',
    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
  ),
)

      ],
    );
  }
}
