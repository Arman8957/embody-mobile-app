
import 'package:flutter/material.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import 'package:michaelcurranmc/core/utils/constants/colors.dart';
import 'package:michaelcurranmc/features/workout/controllers/exercisse_list_controller.dart';
import 'package:michaelcurranmc/features/workout/controllers/workflow_controler.dart';
import 'package:michaelcurranmc/features/workout/widgets/add_exercise_dialog.dart';

class AddExercise extends StatelessWidget {
  final ExerciseListController controller = Get.put(ExerciseListController());
  final CreateWorkflowController workflowController = Get.put(CreateWorkflowController());
  AddExercise({super.key});

  final RxSet<String> selectedExercises = <String>{}.obs;

  void _showAddExerciseDialog() => Get.dialog(AddExerciseDialog());

  void _toggleExerciseSelection(String id) {
    selectedExercises.contains(id)
        ? selectedExercises.remove(id)
        : selectedExercises.add(id);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primaryBackground,
      appBar: AppBar(
        title: const Text('Exercise List'),
        backgroundColor: AppColors.success,
        foregroundColor: Colors.white,
      ),
      body: Column(
        children: [
          _buildsearchbar(context),

          // 📋 Exercise list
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
      floatingActionButton: FloatingActionButton(
        onPressed: _showAddExerciseDialog,
        backgroundColor: AppColors.checkboxColor,
        child: const Icon(Icons.add, color: Colors.white),
      ),
    );
  }

  Widget _buildExerciseTile(dynamic exercise) {
    return Obx(() {
      final isSelected = selectedExercises.contains(exercise.id);

      return GestureDetector(
        onTap: () => _toggleExerciseSelection(exercise.id),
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
                  onPressed: (_) {
                    workflowController.removeSetFromExercise(exercise.id, 0);
                    selectedExercises.remove(exercise.id);
                  },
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
              subtitle: Text("${exercise.sets.length} set(s)"),
            ),
          ),
        ),
      );
    });
  }

  Widget _buildBottomSelectionButton() {
    return Obx(
      () => selectedExercises.isNotEmpty
          ? Container(
              padding: const EdgeInsets.all(16),
              child: ElevatedButton(
                onPressed: () {
                  for (final id in selectedExercises) {
                    final index = controller.filteredExercises.indexWhere(
                      (ex) => ex.id == id,
                    );
                    if (index != -1) {
                      controller.selectExerciseByIndex(index);
                    }
                  }
                  Get.back();
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.success,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(26),
                  ),
                ),
                child: Text(
                  '${selectedExercises.length} exercise${selectedExercises.length == 1 ? '' : 's'} selected',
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

  Widget _buildsearchbar(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: TextField(
        onChanged: controller.filteredExercises.isEmpty
            ? null
            : (value) {
                controller.searchQuery.value = value;
                controller.filterExercises();
              },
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
          focusColor: AppColors.greenbutton,
          hintText: "Search exercises...",
          prefixIcon: const Icon(Iconsax.search_normal_1),
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
        ),
      ),
    );
  }
}
