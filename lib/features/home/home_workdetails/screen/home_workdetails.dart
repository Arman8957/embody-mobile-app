// import 'package:flutter/material.dart';
// import 'package:michaelcurranmc/core/utils/constants/icon_path.dart';
// import 'package:michaelcurranmc/features/home/home_workdetails/screen/workout_details_more.dart';
// import 'package:michaelcurranmc/features/home/home_workdetails/widget/workout_item.dart';
// import 'package:michaelcurranmc/features/home/home_workdetails/widget/social_icon.dart';
// import 'package:michaelcurranmc/features/home/home_workdetails/widget/stat_block.dart';
// import '../../home_workouts/screen/comment.dart';

// class HomeWorkoutDetails extends StatelessWidget {
//   const HomeWorkoutDetails({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.white,
//       appBar: AppBar(
//         backgroundColor: Colors.white,
//         elevation: 0,
//         leading: IconButton(
//           icon: const Icon(Icons.arrow_back, color: Colors.black),
//           onPressed: () => Navigator.pop(context),
//         ),
//         title: const Text(
//           'Workout Detail',
//           style: TextStyle(
//             fontFamily: 'Manrope',
//             color: Colors.black,
//             fontWeight: FontWeight.w600,
//           ),
//         ),
//         centerTitle: true,
//         actions: [
//           IconButton(
//             icon: const Icon(Icons.more_vert, color: Colors.black),
//             onPressed: () {
//               showModalBottomSheet(
//                 context: context,
//                 shape: const RoundedRectangleBorder(
//                   borderRadius: BorderRadius.vertical(top: Radius.circular(12)),
//                 ),
//                 builder: (_) => WorkoutDetailsMore(),
//               );
//             },
//           ),
//         ],
//       ),

//       body: SingleChildScrollView(
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             ListTile(
//               leading: const CircleAvatar(
//                 backgroundImage: AssetImage('assets/images/avatarimage.png'),
//                 radius: 20, // 👈 40x40 avatar
//               ),
//               title: Row(
//                 children: const [
//                   Text(
//                     'JaneFisher',
//                     style: TextStyle(
//                       fontFamily: 'Manrope',
//                       fontWeight: FontWeight.w600,
//                       fontSize: 12, // 👈 12px text
//                     ),
//                   ),
//                   SizedBox(width: 4),
//                   Icon(Icons.verified, color: Colors.blue, size: 16),
//                 ],
//               ),
//               subtitle: const Text(
//                 'Yesterday',
//                 style: TextStyle(fontFamily: 'Manrope', fontSize: 12),
//               ),
//             ),
//             const Padding(
//               padding: EdgeInsets.symmetric(horizontal: 16.0),
//               child: Text(
//                 'Chest + Tris',
//                 style: TextStyle(
//                   fontFamily: 'Manrope',
//                   fontSize: 16,
//                   fontWeight: FontWeight.w700,
//                 ),
//               ),
//             ),
//             const Padding(
//               padding: EdgeInsets.symmetric(horizontal: 16.0, vertical: 4),
//               child: Text(
//                 'Overall: A. Pump: A. Stamina: A. Sleep: 9. Calories: 804',
//                 style: TextStyle(
//                   fontSize: 14,
//                   fontFamily: 'Manrope',
//                   color: Colors.black54,
//                 ),
//               ),
//             ),
//             const SizedBox(height: 12),
//             Padding(
//               padding: const EdgeInsets.symmetric(horizontal: 16.0),
//               child: Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                 children: const [
//                   StatBlock(title: 'Exes', value: '4'),
//                   StatBlock(title: 'Sets', value: '16'),
//                   StatBlock(title: 'Reps', value: '120'),
//                   StatBlock(title: 'Duration', value: '60 mins'),
//                   StatBlock(title: 'Volume', value: '2.78 KG'),
//                 ],
//               ),
//             ),
//             const SizedBox(height: 12),
//             Center(
//               child: Image.asset(
//                 'assets/images/gymimage.png',
//                 width: 395,
//                 height: 240,
//                 fit: BoxFit.cover,
//               ),
//             ),
//             const SizedBox(height: 12),
//             Padding(
//               padding: const EdgeInsets.only(left: 10.0, right: 8.0),
//               child: Row(
//                 mainAxisAlignment: MainAxisAlignment.start,
//                 children: [
//                   const SocialIcon(iconPath: IconPath.react, label: '1.3k'),
//                   const SizedBox(width: 40),
//                   SocialIcon(
//                     iconPath: IconPath.comment,
//                     label: '10',
//                     onTap: () {
//                       Navigator.push(
//                         context,
//                         MaterialPageRoute(
//                           builder: (_) => const CommentPage(),
//                         ),
//                       );
//                     },
//                   ),
//                   const SizedBox(width: 40),
//                   const SocialIcon(iconPath: IconPath.share, label: '3'),
//                 ],
//               ),
//             ),
//             const Divider(thickness: 0.4, color: Colors.grey),
//             const SizedBox(height: 4),
//             const Padding(
//               padding: EdgeInsets.symmetric(horizontal: 16.0),
//               child: Text(
//                 'Workout',
//                 style: TextStyle(
//                   fontSize: 16,
//                   fontWeight: FontWeight.w600,
//                   fontFamily: 'Manrope',
//                 ),
//               ),
//             ),
//             const SizedBox(height: 12),
//             const WorkoutItem(
//               title: '6 sets Bench Press',
//               sets: ['61.5kg x 12 reps', '8.5kg x 8 reps', '92kg x 12 reps', '102kg x 6 reps'],
//             ),
//             const WorkoutItem(
//               title: '4 sets Chest Dip',
//               sets: ['61.5kg x 12 reps', '8.5kg x 8 reps', '92kg x 12 reps', '102kg x 6 reps'],
//             ),
//             const WorkoutItem(
//               title: '1 sets Triceps Extension (Cable)',
//               sets: ['61.5kg x 12 reps', '8.5kg x 8 reps', '92kg x 12 reps', '102kg x 6 reps'],
//             ),
//             const WorkoutItem(
//               title: '1 sets Single Arm Triceps Pushdown (Cable)',
//               sets: [],
//             ),
//             const WorkoutItem(
//               title: 'Treadmill',
//               sets: [],
//             ),
//             const SizedBox(height: 24),
//           ],
//         ),
//       ),
//     );
//   }
// }
