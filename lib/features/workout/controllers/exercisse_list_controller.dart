import 'package:get/get.dart';
import 'package:michaelcurranmc/features/workout/models/workout_model.dart';

class ExerciseListController extends GetxController {
  // Observable variables
  RxList<Exercise> exercises = <Exercise>[].obs;
  RxList<Exercise> filteredExercises = <Exercise>[].obs;
  RxString searchQuery = ''.obs;
  
  // Dropdown options
  final List<String> exerciseTypes = ['strength', 'cardio', 'flexibility', 'balance', 'plyometric', 'powerlifting', 'olympic_lifting'];

  @override
  void onInit() {
    super.onInit();
    // Load sample data
    exercises.addAll([
      Exercise(id: '1', workoutId: '1', name: "Push Ups", type: "strength", timerActive: false, createdAt: DateTime.now(), sets: []),
      Exercise(id: '2', workoutId: '2', name: "Running", type: "cardio", timerActive: false, createdAt: DateTime.now(), sets: []),
    ]);
    filteredExercises.value = List.from(exercises);
    debounce(searchQuery, (_) => filterExercises(), time: const Duration(milliseconds: 300));
  }

  void updateSearchQuery(String query) => searchQuery.value = query;

  void filterExercises() {
    filteredExercises.value = searchQuery.value.isEmpty 
        ? List.from(exercises)
        : exercises.where((e) => e.name.toLowerCase().contains(searchQuery.value.toLowerCase()) || 
                                e.type.toString().toLowerCase().contains(searchQuery.value.toLowerCase())).toList();
  }

  void addExercise({required String name, required String type, int distanceKm = 5, String duration = "00:30:00"}) {
    String id = DateTime.now().millisecondsSinceEpoch.toString();
    exercises.add(Exercise(
      id: id, workoutId: id, name: name, type: type, timerActive: false, createdAt: DateTime.now(),
      sets: [Set(id: '${id}_set', exerciseId: id, setNumber: 1, timerActive: false, weight: null, reps: null, distanceKm: distanceKm, duration: duration, createdAt: DateTime.now())]
    ));
    filterExercises();
    Get.snackbar('Success', 'Exercise "$name" added!', snackPosition: SnackPosition.BOTTOM);
  }

  void removeExercise(String exerciseId) {
    exercises.removeWhere((e) => e.id == exerciseId);
    filterExercises();
    Get.snackbar('Success', 'Exercise removed!', snackPosition: SnackPosition.BOTTOM);
  }

  void clearSearch() {
    searchQuery.value = '';
    filterExercises();
  }
}
