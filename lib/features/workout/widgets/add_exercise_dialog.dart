// ignore_for_file: library_private_types_in_public_api

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:michaelcurranmc/core/utils/constants/colors.dart';
import 'package:michaelcurranmc/features/workout/controllers/exercisse_list_controller.dart';
import 'package:michaelcurranmc/features/workout/workout_services/workout_service.dart';

class AddExerciseDialog extends StatelessWidget {
  AddExerciseDialog({super.key});

  final ExerciseListController controller = Get.find();
  final WorkoutService workoutService = Get.put(WorkoutService());
  final _formKey = GlobalKey<FormState>();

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
                controller: controller.nameController,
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
              Obx(
                () => DropdownButtonFormField<String>(
                  dropdownColor: Colors.white,
                  value: controller.selectedType.value,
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
                            style: manropeTextStyle.copyWith(
                              color: Colors.black,
                            ),
                          ),
                        ),
                      )
                      .toList(),
                  onChanged: (value) {
                    if (value != null) controller.selectedType.value = value;
                  },
                ),
              ),
              const SizedBox(height: 16),

              /// Distance or Weight + Unit Dropdown
              Obx(
                () => Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: TextFormField(
                        controller: controller.measurementController,
                        keyboardType: TextInputType.number,
                        style: manropeTextStyle.copyWith(color: Colors.black),
                        decoration: InputDecoration(
                          labelText: controller
                              .selectedUnit
                              .value, // 👈 directly use unit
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
                        value: controller.selectedUnit.value,
                        style: manropeTextStyle.copyWith(color: Colors.black),
                        decoration: InputDecoration(
                          labelText: "Unit",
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
                          if (value != null) {
                            controller.selectedUnit.value =
                                value; // updates label
                          }
                        },
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 16),

              /// Reps
              TextFormField(
                controller: controller.repsController,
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
                controller: controller.timecontroller,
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
            // if (_formKey.currentState?.validate() ?? false) {
            //   Get.snackbar("Posting", "Please wait...");

            //   String formattedDuration = "00:00:00";
            //   if (controller.timecontroller.text.isNotEmpty) {
            //     String minutes = controller.timecontroller.text.padLeft(2, '0');
            //     formattedDuration = "00:$minutes:00";
            //   }

            //   final result = await workoutService.postWorkout(
            //     title: "Workout Title",
            //     description: "Workout Description",
            //     exercises: [
            //       {
            //         "name": controller.nameController.text.trim(),
            //         "type": controller.selectedType.value,
            //         "sets": [
            //           {
            //             "setNumber": 1,
            //             "distanceKm": controller.selectedUnit.value == "KM"
            //                 ? int.tryParse(
            //                         controller.measurementController.text,
            //                       ) ??
            //                       0
            //                 : 0,
            //             "weightKg": controller.selectedUnit.value == "KG"
            //                 ? int.tryParse(
            //                         controller.measurementController.text,
            //                       ) ??
            //                       0
            //                 : 0,
            //             "reps":
            //                 int.tryParse(controller.repsController.text) ?? 0,
            //             "duration": formattedDuration,
            //           },
            //         ],
            //       },
            //     ],
            //   );
            //   if (result != null && result["success"] == true) {
            //     Get.back();
            //     Get.snackbar("Success", "Workout added successfully!");
            //   } else {
            //     Get.snackbar(
            //       "Error",
            //       "Failed to add workout",
            //     );
            //   }
            // }
            controller.addExercise(
              name: controller.nameController.text.trim(),
              type: controller.selectedType.value,
              unit: controller.selectedUnit.value,
              
              
            );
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