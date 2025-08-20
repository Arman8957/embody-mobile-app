// import 'package:michaelcurranmc/features/workout/models/set_model.dart';

// class ExerciseCreateModel {
//   final String? id;
//   final String? workoutId;
//   final String name;
//   final String? type;
//   final bool timerActive;
//   final String? createdAt;
//   final List<SetCreateModel> sets;

//   ExerciseCreateModel({
//     this.id,
//     this.workoutId,
//     required this.name,
//     this.type,
//     this.timerActive = false,
//     this.createdAt,
//     required this.sets,
//   });

//   factory ExerciseCreateModel.fromJson(Map<String, dynamic> json) => ExerciseCreateModel(
//     id: json['id'],
//     workoutId: json['workout_id'],
//     name: json['name'] ?? '',
//     type: json['type'],
//     timerActive: json['timer_active'] ?? false,
//     createdAt: json['created_at'],
//     sets: json['sets'] != null
//         ? (json['sets'] as List).map((s) => SetCreateModel.fromJson(s)).toList()
//         : [],
//   );

// //   Map<String, dynamic> toJson() => {
// //     if (id != null) 'id': id,
// //     if (workoutId != null) 'workout_id': workoutId,
// //     'name': name,
// //     if (type != null) 'type': type,
// //     'timer_active': timerActive,
// //     if (createdAt != null) 'created_at': createdAt,
// //     'sets': sets.map((s) => s.toJson()).toList(),
// //   };

// //   // Helper method to create a copy with updated values
// //   ExerciseCreateModel copyWith({
// //     String? id,
// //     String? workoutId,
// //     String? name,
// //     String? type,
// //     bool? timerActive,
// //     String? createdAt,
// //     List<SetCreateModel>? sets,
// //   }) {
// //     return ExerciseCreateModel(
// //       id: id ?? this.id,
// //       workoutId: workoutId ?? this.workoutId,
// //       name: name ?? this.name,
// //       type: type ?? this.type,
// //       timerActive: timerActive ?? this.timerActive,
// //       createdAt: createdAt ?? this.createdAt,
// //       sets: sets ?? this.sets,
// //     );
// //   }
// }