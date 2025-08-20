// import 'package:michaelcurranmc/features/workout/models/exercise_model.dart';

// class CreateWorkoutModel {
//   String? title;
//   String? description;
//   DateTime? datetime;
//   int? duration;
//   int? volume;
//   List<ExerciseCreateModel>? exercises;

//   CreateWorkoutModel({
//     this.title,
//     this.description,
//     this.datetime,
//     this.duration,
//     this.volume,
//     this.exercises,
//   });

//   factory CreateWorkoutModel.fromJson(Map<String, dynamic> json) => CreateWorkoutModel(
//     title: json['title'],
//     description: json['description'],
//     datetime: json['datetime'] != null ? DateTime.parse(json['datetime']) : null,
//     duration: json['duration'],
//     volume: json['volume'],
//     exercises: json['exercises'] != null
//         ? (json['exercises'] as List).map((e) => ExerciseCreateModel.fromJson(e)).toList()
//         : null,
//   );
// }