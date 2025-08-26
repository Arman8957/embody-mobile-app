import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:michaelcurranmc/core/utils/constants/colors.dart';
import 'package:michaelcurranmc/features/workout/controllers/exercisse_list_controller.dart';
import 'package:michaelcurranmc/features/workout/workout_services/workout_service.dart';

class AddExerciseDialog extends StatefulWidget {
  AddExerciseDialog({super.key});

  @override
  _AddExerciseDialogState createState() => _AddExerciseDialogState();
}

class _AddExerciseDialogState extends State<AddExerciseDialog> {
  final ExerciseListController controller = Get.find();
  final _formKey = GlobalKey<FormState>();

  late String selectedType;
  late String selectedUnit;

  final nameController = TextEditingController();
  final distanceController = TextEditingController();
  final durationController = TextEditingController();
  final repsController = TextEditingController();

  final WorkoutService workoutService = Get.put(WorkoutService());

  @override
  void initState() {
    super.initState();
    selectedType = controller.exerciseTypes.first;
    selectedUnit = controller.exerciseMeasurements.first;
  }

  @override
  void dispose() {
    nameController.dispose();
    distanceController.dispose();
    durationController.dispose();
    repsController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final manropeTextStyle = GoogleFonts.manrope();

    return AlertDialog(
      backgroundColor: Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      title: Text('Add New Exercise', style: manropeTextStyle),
      content: Form(
        key: _formKey,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              /// Exercise Name
              TextFormField(
                controller: nameController,
                style: manropeTextStyle.copyWith(color: Colors.black),
                decoration: InputDecoration(
                  labelText: 'Exercise Name',
                  labelStyle: manropeTextStyle.copyWith(color: Colors.black),
                  border: const OutlineInputBorder(),
                  hintText: 'e.g., Push Ups',
                  hintStyle: manropeTextStyle.copyWith(color: Colors.black),
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Please enter an exercise name';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),

              /// Exercise Type Dropdown
              DropdownButtonFormField<String>(
                dropdownColor: Colors.white,
                value: selectedType,
                style: manropeTextStyle.copyWith(color: Colors.black),
                decoration: InputDecoration(
                  labelText: 'Exercise Type',
                  labelStyle: manropeTextStyle.copyWith(color: Colors.black),
                  border: const OutlineInputBorder(),
                ),
                items: controller.exerciseTypes
                    .map(
                      (type) => DropdownMenuItem(
                        value: type,
                        child: Text(
                          type.replaceAll('_', ' ').toUpperCase(),
                          style: manropeTextStyle.copyWith(color: Colors.black),
                        ),
                      ),
                    )
                    .toList(),
                onChanged: (value) {
                  setState(() {
                    selectedType = value ?? controller.exerciseTypes.first;
                  });
                },
              ),
              const SizedBox(height: 16),

              /// Distance or Weight + Unit Dropdown
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: TextFormField(
                      controller: distanceController,
                      keyboardType: TextInputType.number,
                      style: manropeTextStyle.copyWith(color: Colors.black),
                      decoration: InputDecoration(
                        labelText: selectedUnit == 'KM'
                            ? 'Distance (km)'
                            : 'Weight (Kg)',
                        labelStyle: manropeTextStyle.copyWith(
                          color: Colors.black,
                        ),
                        border: const OutlineInputBorder(),
                        hintText: '0',
                        hintStyle: manropeTextStyle.copyWith(
                          color: Colors.black,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: DropdownButtonFormField<String>(
                      dropdownColor: Colors.white,
                      value: selectedUnit,
                      style: manropeTextStyle.copyWith(color: Colors.black),
                      decoration: InputDecoration(
                        labelText: 'Unit',
                        labelStyle: manropeTextStyle.copyWith(
                          color: Colors.black,
                        ),
                        border: const OutlineInputBorder(),
                      ),
                      items: controller.exerciseMeasurements
                          .map(
                            (unit) => DropdownMenuItem(
                              value: unit,
                              child: Text(
                                unit.toUpperCase(),
                                style: manropeTextStyle.copyWith(
                                  color: Colors.black,
                                ),
                              ),
                            ),
                          )
                          .toList(),
                      onChanged: (value) {
                        setState(() {
                          selectedUnit =
                              value ?? controller.exerciseMeasurements.first;
                        });
                      },
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),

              /// Reps
              TextFormField(
                controller: repsController,
                keyboardType: TextInputType.number,
                style: manropeTextStyle.copyWith(color: Colors.black),
                decoration: InputDecoration(
                  labelText: 'Reps',
                  labelStyle: manropeTextStyle.copyWith(color: Colors.black),
                  border: const OutlineInputBorder(),
                  hintText: '00',
                  hintStyle: manropeTextStyle.copyWith(color: Colors.black),
                ),
              ),
              const SizedBox(height: 16),

              /// Duration
              TextFormField(
                controller: durationController,
                keyboardType: TextInputType.number,
                style: manropeTextStyle.copyWith(color: Colors.black),
                inputFormatters: [
                  FilteringTextInputFormatter.digitsOnly,
                  LengthLimitingTextInputFormatter(2),
                ],
                decoration: InputDecoration(
                  labelText: 'Duration (minutes)',
                  labelStyle: manropeTextStyle.copyWith(color: Colors.black),
                  border: const OutlineInputBorder(),
                  hintText: 'e.g., 10',
                  hintStyle: manropeTextStyle.copyWith(color: Colors.black),
                ),
                validator: (value) {
                  if (value != null && value.isNotEmpty) {
                    int? minutes = int.tryParse(value);
                    if (minutes == null || minutes < 0 || minutes > 59) {
                      return 'Enter a valid minute value (0-59)';
                    }
                  }
                  return null;
                },
              ),
            ],
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Get.back(),
          child: Text(
            'Cancel',
            style: manropeTextStyle.copyWith(color: Colors.black),
          ),
        ),
        ElevatedButton(
          onPressed: () async {
            if (_formKey.currentState?.validate() ?? false) {
              Get.snackbar("Posting", "Please wait...");

              String formattedDuration = "00:00:00";
              if (durationController.text.isNotEmpty) {
                String minutes = durationController.text.padLeft(2, '0');
                formattedDuration = "00:$minutes:00";
              }

              final result = await workoutService.createWorkout(
                title: "Workout Title",
                description: "Workout Description",
                exercises: [
                  {
                    "name": nameController.text.trim(),
                    "type": selectedType,
                    "sets": [
                      {
                        "setNumber": 1,
                        "distanceKm": selectedUnit == "KM"
                            ? int.tryParse(distanceController.text) ?? 0
                            : 0,
                        "weightKg": selectedUnit == "KG"
                            ? int.tryParse(distanceController.text) ?? 0
                            : 0,
                        "reps": int.tryParse(repsController.text) ?? 0,
                        "duration": formattedDuration,
                      },
                    ],
                  },
                ],
              );

              if (result["success"]) {
                Get.back();
                Get.snackbar("Success", "Workout added successfully!");
              } else {
                Get.snackbar(
                  "Error",
                  result["message"] ?? "Failed to add workout",
                );
              }
            }
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.success,
            foregroundColor: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 20),
          ),
          child: Text(
            'Add Exercise',
            style: manropeTextStyle.copyWith(
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ],
    );
  }
}
