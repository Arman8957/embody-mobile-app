// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:michaelcurranmc/core/common/styles/global_text_style.dart';
import 'package:michaelcurranmc/core/utils/constants/colors.dart';
import 'package:michaelcurranmc/features/workout/controllers/workout_controller.dart';

class AddExercise extends StatelessWidget {
  AddExercise({super.key});
  final Workoutcontroller controller = Get.put(Workoutcontroller());
  void _showAddExerciseDialog(BuildContext context) {
    final TextEditingController nameController = TextEditingController();
    final TextEditingController typeController = TextEditingController();

    Get.dialog(
      AlertDialog(
        backgroundColor: AppColors.primaryBackground,
        title: const Text('Add New Exercise'),
        content: StatefulBuilder(
          builder: (context, setState) {
            return Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: nameController,
                  decoration: const InputDecoration(labelText: 'Exercise Name'),
                ),
                const SizedBox(height: 16),
                TextField(
                  controller: typeController,
                  decoration: const InputDecoration(labelText: 'Exercise Type'),
                ),
                const SizedBox(height: 16),
              ],
            );
          },
        ),
        actions: [
          TextButton(onPressed: () => Get.back(), child: const Text('Cancel')),
          ElevatedButton(
            onPressed: () {
              // controller.addExercise(
              //   exercise: Exercise(
              //     id: '',
              //     workoutId: '', // Assuming workoutId is not needed here
              //     name: nameController.text,
              //     type: typeController.text,
              //     sets: [], // Assuming sets are handled separately
              //   ),
              // );
            },
            child: TextButton(onPressed: () {}, child: Text('Add Exercise')),
          ),
        ],
      ),
    );
  }
  @override
  Widget build(BuildContext context) {
    // final Workoutcontroller controller = Get.find();
    return Scaffold(
      backgroundColor: AppColors.primaryBackground,
      body: Padding(
        padding: const EdgeInsets.only(top: 80, left: 16, right: 16),
        child: Column(
          children: [
            Row(
              children: [
                Expanded(
                  child: SizedBox(
                    height: 48,
                    child: TextField(
                      // --- EDITED SECTION 1: Updated onChanged handler ---
                      onChanged: (value) => controller.updateSearchQuery(value),
                      // ----------------------------------------------------
                      decoration: InputDecoration(
                        hintText: 'Dumbbell Flyes',
                        prefixIcon: Padding(
                          padding: const EdgeInsets.all(12.0),
                          child: SvgPicture.asset(
                            "assets/icons/search.svg",
                            height: 15,
                            width: 15,
                          ),
                        ),
                        border: OutlineInputBorder(
                          borderSide: BorderSide(color: AppColors.borderColor),
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Container(
                  height: 48,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: AppColors.greenbutton),
                  ),
                  child: IconButton(
                    onPressed: () => _showAddExerciseDialog(context),
                    icon: const Icon(Icons.add),
                    color: AppColors.greenbutton,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),

            Obx(() {
              return controller.selectedExercises.isNotEmpty
                  ? Padding(
                      padding: const EdgeInsets.only(left: 16, right: 16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              const Text(
                                "Selected",
                                style: TextStyle(fontWeight: FontWeight.bold),
                              ),
                              Container(
                                height: 40,
                                width: 60,
                                decoration: BoxDecoration(
                                  color: AppColors.greenbutton,
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: Center(
                                  child: Text(
                                    "Add",
                                    style: getTextStyle(
                                      fontSize: 14,
                                      fontWeight: FontWeight.w700,
                                      color: AppColors.primaryBackground,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 8),
                          Column(
                            children: controller.selectedExercises
                                .map(
                                  (e) => Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 8,
                                      vertical: 4,
                                    ),
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Checkbox(
                                          activeColor: AppColors.checkboxColor,
                                          checkColor:
                                              AppColors.primaryBackground,
                                          focusColor: AppColors.checkboxColor,
                                          value: true,
                                          onChanged: (value) {},
                                        ),
                                        // --- EDITED SECTION 2: Display name and type for selected exercises ---
                                        Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text(e.name),
                                            Text(
                                              e.type ?? '',
                                              style: const TextStyle(
                                                fontSize: 12,
                                                color: Colors.grey,
                                              ),
                                            ),
                                          ],
                                        ),
                                        // ----------------------------------------------------------------------
                                        const SizedBox(width: 8),
                                        IconButton(
                                          icon: const Icon(Icons.close),
                                          onPressed: () =>
                                              controller.toggleSelection(e),
                                        ),
                                      ],
                                    ),
                                  ),
                                )
                                .toList(),
                          ),
                          const SizedBox(height: 16),
                        ],
                      ),
                    )
                  : Container();
            }),

            Expanded(
              child: Obx(() {
                // final filteredExercises = controller.filteredExercises;
                return Container(
                  height: MediaQuery.of(context).size.height * 0.35,
                  alignment: Alignment.topCenter,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: Colors.grey.withOpacity(0.3)),
                  ),
                  padding: EdgeInsets.zero,
                  child: ListView(
                    padding: EdgeInsets.zero,
                    children: controller.generateDummyWorkouts().map((entry) {
                      return Theme(
                        data: Theme.of(context).copyWith(
                          dividerColor: Colors.transparent,
                          splashColor: Colors.transparent,
                          highlightColor: Colors.transparent,
                        ),
                        child: ExpansionTile(
                          tilePadding: const EdgeInsets.symmetric(
                            horizontal: 12,
                          ),
                          iconColor: Colors.black,
                          collapsedIconColor: Colors.black,
                          title: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Container(
                                height: 40,
                                color: AppColors.borderColor,
                                alignment: Alignment.center,
                                child: Text(
                                  entry.data.title,
                                  style: TextStyle(
                                    color: AppColors.textPrimary,
                                    fontSize: 16,
                                  ),
                                ),
                              ),
                              Align(
                                alignment: Alignment.centerLeft,
                                child: Divider(
                                  thickness: 1,
                                  color: Colors.grey.withOpacity(0.5),
                                  height: 10,
                                ),
                              ),
                            ],
                          ),
                          childrenPadding: const EdgeInsets.only(bottom: 10),
                          children: entry.data.exercises.map((exercise) {
                            return Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 16.0,
                              ),
                              child: ListTile(
                                dense: true,
                                contentPadding: EdgeInsets.zero,
                                // --- EDITED SECTION 3: Display name and type for available exercises ---
                                title: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(exercise.name),
                                    Text(
                                      exercise.type ?? '',
                                      style: const TextStyle(
                                        fontSize: 12,
                                        color: Colors.grey,
                                      ),
                                    ),
                                  ],
                                ),
                                
                                trailing: Icon(
                                  controller.selectedExercises.contains(
                                        exercise,
                                      )
                                      ? Icons.check
                                      : Icons.add,
                                  color:
                                      controller.selectedExercises.contains(
                                        exercise,
                                      )
                                      ? Colors.green
                                      : Colors.black,
                                ),
                                onTap: () =>
                                    controller.toggleSelection(exercise),
                              ),
                            );
                          }).toList(),
                        ),
                      );
                    }).toList(),
                  ),
                );
              }),
            ),
          ],
        ),
      ),
    );
  }
}
