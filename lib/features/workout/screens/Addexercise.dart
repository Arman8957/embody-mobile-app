// ignore_for_file: file_names, must_be_immutable

import 'package:flutter/material.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import 'package:michaelcurranmc/core/utils/constants/colors.dart';
import 'package:michaelcurranmc/features/workout/controllers/exercisse_list_controller.dart';
import 'package:michaelcurranmc/features/workout/controllers/workout_controller.dart';
import 'package:michaelcurranmc/features/workout/models/exercise_model.dart';

class AddExercise extends StatelessWidget {
  final ExerciseListController controller = Get.put(ExerciseListController());
  TextEditingController searchController = TextEditingController();

  AddExercise({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primaryBackground,
      floatingActionButton: CircleAvatar(
        backgroundColor: AppColors.greenbutton,
        radius: 30,
        child: IconButton(
          onPressed: () {
            Workoutcontroller().showaddexercise(context);
          },
          icon: Icon(Iconsax.add, color: AppColors.primaryBackground, size: 30),
        ),
      ),
      appBar: AppBar(
        title: const Text('Exercise List'),
        backgroundColor: AppColors.success,
        foregroundColor: Colors.white,
      ),
      body: Column(
        children: [
          _buildSearchBar(context),

          /// 📋 Exercise list
          Expanded(
            child: Obx(
              () => controller.filteredExercises.isEmpty
                  ? const Center(child: Text("No exercises"))
                  : ListView.separated(
                      padding: const EdgeInsets.all(16),
                      itemCount: controller.filteredExercises.length,
                      separatorBuilder: (_, __) => const SizedBox(height: 8),
                      itemBuilder: (_, i) =>
                          _buildExerciseTile(controller.filteredExercises[i]),
                    ),
            ),
          ),

          _buildBottomSelectionButton(),
        ],
      ),
    );
  }

  /// 🔍 Search
  Widget _buildSearchBar(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: TextField(
       controller: searchController,
        onChanged: controller.updateSearchQuery,
        style: const TextStyle(color: Colors.black),
        decoration: InputDecoration(
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: BorderSide(color: AppColors.greenbutton),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: BorderSide(color: AppColors.unselected),
          ),
          hintText: "Search exercises...",
          prefixIcon: const Icon(Iconsax.search_normal_1),
          suffixIcon: IconButton(
            onPressed: () {
              controller.clearSearch();
              searchController.clear();
            },
            icon: Icon(Iconsax.close_circle5, color: AppColors.unselected),
          ),
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
        ),
      ),
    );
  }

  /// 🏋️ Exercise Tile
  Widget _buildExerciseTile(Exercise exercise) {
    return Obx(() {
      final isSelected = controller.isExerciseSelected(exercise);

      return GestureDetector(
        onTap: () => controller.toggleExerciseSelection(exercise),
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            color: Colors.white,
            border: Border.all(
              color: isSelected ? AppColors.success : Colors.grey.shade300,
              width: 2,
            ),
          ),
          child: Slidable(
            key: ValueKey(exercise.id),
            endActionPane: ActionPane(
              motion: const ScrollMotion(),
              children: [
                SlidableAction(
                  onPressed: (_) => controller.removeExerciseById(exercise.id),
                  backgroundColor: Colors.red,
                  foregroundColor: Colors.white,
                  icon: Icons.delete,
                  label: 'Delete',
                ),
              ],
            ),
            child: ListTile(
              contentPadding: const EdgeInsets.all(16),
              leading: CircleAvatar(
                backgroundColor: AppColors.greencontainer,
                child: Icon(
                  _getExerciseIcon(exercise.type),
                  color: AppColors.greenbutton,
                ),
              ),
              title: Text(
                exercise.name,
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: isSelected ? AppColors.success : Colors.black,
                ),
              ),
              subtitle: Text("Type: ${exercise.type}"),
            ),
          ),
        ),
      );
    });
  }

  /// ✅ Bottom button
  Widget _buildBottomSelectionButton() {
    return Obx(
      () => controller.selectedExercises.isNotEmpty
          ? Container(
              padding: const EdgeInsets.all(16),
              child: ElevatedButton(
                onPressed: () {
                  // Handle selected exercises (send to workflow, save, etc.)
                  Get.back(result: controller.selectedExercises);
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.success,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(26),
                  ),
                ),
                child: Text(
                  '${controller.selectedExercises.length} exercise${controller.selectedExercises.length == 1 ? '' : 's'} selected',
                ),
              ),
            )
          : const SizedBox.shrink(),
    );
  }

  IconData _getExerciseIcon(String type) {
    switch (type.toLowerCase()) {
      case 'strength':
        return Icons.fitness_center;
      case 'cardio':
        return Icons.directions_run;
      default:
        return Icons.sports_gymnastics;
    }
  }
}
