import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart'; // Import the google_fonts package
import 'package:michaelcurranmc/core/utils/constants/colors.dart';
import 'package:michaelcurranmc/features/workout/controllers/exercisse_list_controller.dart';
import 'package:michaelcurranmc/features/workout/widgets/add_exercise_dialog.dart';

class Addexercise extends StatelessWidget {
  Addexercise({super.key});
  final ExerciseListController controller = Get.put(ExerciseListController());
  final RxSet<String> selectedExercises = <String>{}.obs;

  void _showAddExerciseDialog(BuildContext context) {
    Get.dialog(AddExerciseDialog());
  }

  void _toggleExerciseSelection(String exerciseId) {
    if (selectedExercises.contains(exerciseId)) {
      selectedExercises.remove(exerciseId);
    } else {
      selectedExercises.add(exerciseId);
    }
  }

  @override
  Widget build(BuildContext context) {
    final FocusNode searchFocusNode = FocusNode();
    final RxBool isFocused = false.obs;

    searchFocusNode.addListener(() {
      isFocused.value = searchFocusNode.hasFocus;
    });

    // Create a text theme with Manrope font
    final manropeTextTheme = GoogleFonts.manropeTextTheme(
      Theme.of(context).textTheme,
    );

    return Theme(
      data: Theme.of(context).copyWith(textTheme: manropeTextTheme),
      child: Scaffold(
        backgroundColor: AppColors.primaryBackground,
        appBar: AppBar(
          title: const Text('Exercise List'),
          backgroundColor: AppColors.success,
          foregroundColor: Colors.white,
          titleTextStyle: manropeTextTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        body: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Row(
                children: [
                  Expanded(
                    child: Obx(
                      () => TextField(
                        focusNode: searchFocusNode,
                        onChanged: controller.updateSearchQuery,
                        style: manropeTextTheme
                            .bodyLarge, // Apply to TextField input
                        decoration: InputDecoration(
                          contentPadding: const EdgeInsets.symmetric(
                            horizontal: 16,
                          ),
                          filled: true,
                          fillColor: isFocused.value
                              ? Colors.white
                              : Colors.grey[100],
                          hintStyle: manropeTextTheme.titleMedium?.copyWith(
                            color: Colors.grey,
                          ),
                          hintText: 'Search exercises...',
                          prefixIcon: Icon(
                            Icons.search,
                            color: isFocused.value
                                ? AppColors.success
                                : AppColors.unselected,
                          ),
                          suffixIcon: controller.searchQuery.value.isNotEmpty
                              ? IconButton(
                                  onPressed: controller.clearSearch,
                                  icon: const Icon(Icons.clear),
                                )
                              : const SizedBox.shrink(),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: BorderSide.none,
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: const BorderSide(
                              color: AppColors.success,
                              width: 2.0,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  FloatingActionButton(
                    mini: true,
                    onPressed: () => _showAddExerciseDialog(context),
                    backgroundColor: AppColors.checkboxColor,
                    child: const Icon(Icons.add, color: Colors.white),
                  ),
                ],
              ),
            ),
            Expanded(
              child: Obx(() {
                if (controller.filteredExercises.isEmpty) {
                  return Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          controller.searchQuery.value.isNotEmpty
                              ? Icons.search_off
                              : Icons.fitness_center,
                          size: 64,
                          color: Colors.grey,
                        ),
                        const SizedBox(height: 16),
                        Text(
                          controller.searchQuery.value.isNotEmpty
                              ? 'No exercises found for "${controller.searchQuery.value}"'
                              : 'No exercises added yet',
                          style: manropeTextTheme.bodyLarge?.copyWith(
                            fontSize: 16,
                            color: Colors.grey,
                          ),
                          textAlign: TextAlign.center,
                        ),
                        if (controller.searchQuery.value.isEmpty) ...[
                          const SizedBox(height: 16),
                          ElevatedButton.icon(
                            onPressed: () => _showAddExerciseDialog(context),
                            icon: const Icon(Icons.add),
                            label: const Text('Add Your First Exercise'),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: AppColors.greenbutton,
                              foregroundColor: Colors.white,
                              textStyle: manropeTextTheme.labelLarge,
                            ),
                          ),
                        ],
                      ],
                    ),
                  );
                }
                return ListView.separated(
                  padding: const EdgeInsets.all(16),
                  itemCount: controller.filteredExercises.length,
                  separatorBuilder: (context, index) =>
                      const SizedBox(height: 8),
                  itemBuilder: (context, index) {
                    final exercise = controller.filteredExercises[index];
                    return Obx(() {
                      final isSelected = selectedExercises.contains(
                        exercise.id,
                      );
                      return GestureDetector(
                        onTap: () {
                          _toggleExerciseSelection(exercise.id);
                        },
                        child: Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(12),
                            color: isSelected
                                ? AppColors.success.withOpacity(0.1)
                                : Colors.white,
                            border: Border.all(
                              color: AppColors.success,
                              width: isSelected ? 2 : 1,
                            ),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.1),
                                spreadRadius: 1,
                                blurRadius: 3,
                                offset: const Offset(0, 1),
                              ),
                            ],
                          ),
                          margin: const EdgeInsets.only(bottom: 8),
                          child: ListTile(
                            contentPadding: const EdgeInsets.all(16),
                            leading: Stack(
                              children: [
                                CircleAvatar(
                                  backgroundColor: AppColors.greenbutton
                                      .withOpacity(0.1),
                                  child: Icon(
                                    _getExerciseIcon(exercise.type),
                                    color: AppColors.greenbutton,
                                  ),
                                ),
                                if (isSelected)
                                  Positioned(
                                    right: -2,
                                    top: -2,
                                    child: Container(
                                      width: 20,
                                      height: 20,
                                      decoration: const BoxDecoration(
                                        color: AppColors.success,
                                        shape: BoxShape.circle,
                                      ),
                                      child: const Icon(
                                        Icons.check,
                                        color: Colors.white,
                                        size: 12,
                                      ),
                                    ),
                                  ),
                              ],
                            ),
                            title: Text(
                              exercise.name,
                              style: manropeTextTheme.titleMedium?.copyWith(
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                                color: isSelected
                                    ? AppColors.success
                                    : Colors.black,
                              ),
                            ),
                            subtitle: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const SizedBox(height: 4),
                                Row(
                                  children: [
                                    Icon(
                                      Icons.category,
                                      size: 16,
                                      color: Colors.grey[600],
                                    ),
                                    const SizedBox(width: 4),
                                    Text(
                                      exercise.type
                                          .replaceAll('_', ' ')
                                          .toUpperCase(),
                                      style: manropeTextTheme.bodyMedium
                                          ?.copyWith(
                                            color: Colors.grey[600],
                                            fontSize: 12,
                                            fontWeight: FontWeight.w500,
                                          ),
                                    ),
                                  ],
                                ),
                                if (exercise.sets.isNotEmpty) ...[
                                  const SizedBox(height: 4),
                                  Row(
                                    children: [
                                      Icon(
                                        Icons.fitness_center,
                                        size: 16,
                                        color: Colors.grey[600],
                                      ),
                                      const SizedBox(width: 4),
                                      Text(
                                        '${exercise.sets.length} set(s)',
                                        style: manropeTextTheme.bodyMedium
                                            ?.copyWith(
                                              color: Colors.grey[600],
                                              fontSize: 12,
                                            ),
                                      ),
                                      if (exercise.sets.first.distanceKm >
                                          0) ...[
                                        const SizedBox(width: 16),
                                        Icon(
                                          Icons.straighten,
                                          size: 16,
                                          color: Colors.grey[600],
                                        ),
                                        const SizedBox(width: 4),
                                        Text(
                                          '${exercise.sets.first.distanceKm} km',
                                          style: manropeTextTheme.bodyMedium
                                              ?.copyWith(
                                                color: Colors.grey[600],
                                                fontSize: 12,
                                              ),
                                        ),
                                      ],
                                      const SizedBox(width: 16),
                                      Icon(
                                        Icons.timer,
                                        size: 16,
                                        color: Colors.grey[600],
                                      ),
                                      const SizedBox(width: 4),
                                      Text(
                                        exercise.sets.first.duration,
                                        style: manropeTextTheme.bodyMedium
                                            ?.copyWith(
                                              color: Colors.grey[600],
                                              fontSize: 12,
                                            ),
                                      ),
                                    ],
                                  ),
                                ],
                              ],
                            ),
                            trailing: IconButton(
                              onPressed: () => Get.dialog(
                                AlertDialog(
                                  title: Text(
                                    'Remove Exercise',
                                    style: manropeTextTheme.titleLarge,
                                  ),
                                  content: Text(
                                    'Are you sure you want to remove "${exercise.name}"?',
                                    style: manropeTextTheme.bodyLarge,
                                  ),
                                  actions: [
                                    TextButton(
                                      onPressed: () => Get.back(),
                                      child: Text(
                                        'Cancel',
                                        style: manropeTextTheme.labelLarge,
                                      ),
                                    ),
                                    ElevatedButton(
                                      onPressed: () {
                                        controller.removeSetFromExercise(
                                          exercise.id,
                                          0,
                                        );
                                        selectedExercises.remove(exercise.id);
                                        Get.back();
                                      },
                                      style: ElevatedButton.styleFrom(
                                        backgroundColor: Colors.red,
                                        foregroundColor: Colors.white,
                                        textStyle: manropeTextTheme.labelLarge,
                                      ),
                                      child: const Text('Remove'),
                                    ),
                                  ],
                                ),
                              ),
                              icon: const Icon(Icons.close, color: Colors.red),
                              tooltip: 'Remove Exercise',
                            ),
                          ),
                        ),
                      );
                    });
                  },
                );
              }),
            ),
            // Bottom Selection Button
            Obx(
              () => selectedExercises.isNotEmpty
                  ? Container(
                      padding: const EdgeInsets.all(16),
                      color: AppColors
                          .primaryBackground, // Match Scaffold background
                      child: SafeArea(
                        child: SizedBox(
                          width: 343,
                          height: 52,
                          child: ElevatedButton(
                            onPressed: () {
                              for (String exerciseId in selectedExercises) {
                                final exerciseIndex = controller
                                    .filteredExercises
                                    .indexWhere((ex) => ex.id == exerciseId);
                                if (exerciseIndex != -1) {
                                  controller.selectExerciseByIndex(
                                    exerciseIndex,
                                  );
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
                              textStyle: manropeTextTheme.labelLarge,
                            ),
                            child: Text(
                              '${selectedExercises.length} exercise${selectedExercises.length == 1 ? '' : 's'} selected',
                              style: const TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ),
                      ),
                    )
                  : const SizedBox.shrink(),
            ),
          ],
        ),
      ),
    );
  }

  IconData _getExerciseIcon(String type) {
    switch (type.toLowerCase()) {
      case 'strength':
        return Icons.fitness_center;
      case 'cardio':
        return Icons.directions_run;
      case 'flexibility':
        return Icons.self_improvement;
      case 'balance':
        return Icons.balance;
      case 'plyometric':
        return Icons.rocket_launch;
      case 'powerlifting':
        return Icons.hardware;
      case 'olympic_lifting':
        return Icons.emoji_events;
      default:
        return Icons.sports_gymnastics;
    }
  }
}
