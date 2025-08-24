import 'package:get/get.dart';
import 'package:michaelcurranmc/features/workout/models/workout_model.dart';
import 'package:michaelcurranmc/features/workout/models/exercise_model.dart';
import 'package:michaelcurranmc/features/workout/models/set_model.dart';

class ExerciseListController extends GetxController {
  // Observable variables
  RxList<Exercise> exercises = <Exercise>[].obs;
  RxList<Exercise> filteredExercises = <Exercise>[].obs;
  RxString searchQuery = ''.obs;
  
  // Dropdown options
  final List<String> exerciseTypes = ['strength', 'cardio', 'flexibility', 'balance', 'plyometric', 'powerlifting', 'olympic_lifting'];
  final List<String> exercisemasaurements = ['km','Kg'];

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

  void addExercise({
    required String name, 
    required String type, 
    int? distance, 
    String? duration, 
    int? reps,
    required String unit,
  }) {
    String id = DateTime.now().millisecondsSinceEpoch.toString();
    
    // Create a Set based on the selected unit
    Set newSet;
    if (unit.toLowerCase() == 'km') {
      newSet = Set(
        id: '${id}_set', 
        exerciseId: id, 
        setNumber: 1, 
        timerActive: false, 
        weight: null, 
        reps: reps, 
        distanceKm: distance, 
        duration: duration, 
        createdAt: DateTime.now()
      );
    } else {
      newSet = Set(
        id: '${id}_set', 
        exerciseId: id, 
        setNumber: 1, 
        timerActive: false, 
        weight: distance, // Using distance field for weight
        reps: reps, 
        distanceKm: null, 
        duration: duration, 
        createdAt: DateTime.now()
      );
    }

    exercises.add(Exercise(
      id: id, 
      workoutId: id, 
      name: name, 
      type: type, 
      timerActive: false, 
      createdAt: DateTime.now(),
      sets: [],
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

// Ensure you also have the Set model defined
class Set {
  final String id;
  final String exerciseId;
  final int setNumber;
  final bool timerActive;
  final int? weight;
  final int? reps;
  final int? distanceKm;
  final String? duration;
  final DateTime createdAt;

  Set({
    required this.id,
    required this.exerciseId,
    required this.setNumber,
    required this.timerActive,
    this.weight,
    this.reps,
    this.distanceKm,
    this.duration,
    required this.createdAt,
  });
}