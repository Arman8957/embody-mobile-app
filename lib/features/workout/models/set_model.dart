// class SetCreateModel {
//   final int setNumber;
//   final double distanceKm;
//   final String duration;

//   SetCreateModel({
//     required this.setNumber,
//     required this.distanceKm,
//     required this.duration,
//   });

//   factory SetCreateModel.fromJson(Map<String, dynamic> json) => SetCreateModel(
//     setNumber: json['setNumber'] ?? 0,
//     distanceKm: (json['distanceKm'] ?? 0).toDouble(),
//     duration: json['duration'] ?? '',
//   );

//   Map<String, dynamic> toJson() => {
//     'setNumber': setNumber,
//     'distanceKm': distanceKm,
//     'duration': duration,
//   };
// }