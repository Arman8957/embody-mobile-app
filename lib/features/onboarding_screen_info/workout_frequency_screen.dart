// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:michaelcurranmc/features/onboarding_screen_info/train_selection_screen.dart';

// class WorkoutFrequencyScreen extends StatefulWidget {
//   const WorkoutFrequencyScreen({super.key});

//   @override
//   State<WorkoutFrequencyScreen> createState() => _WorkoutFrequencyScreenState();
// }

// class _WorkoutFrequencyScreenState extends State<WorkoutFrequencyScreen> {
//   List<bool> selectedDays = List.filled(7, false);
//   final dayLabels = ['S', 'M', 'T', 'W', 'T', 'F', 'S'];

//   @override
//   Widget build(BuildContext context) {
//     final h = MediaQuery.of(context).size.height;
//     final screenWidth = MediaQuery.of(context).size.width;

//     return Scaffold(
//       backgroundColor: Colors.white,
//       body: SafeArea(
//         child: Padding(
//           padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               // Step indicator
//               Row(
//                 children: List.generate(4, (index) {
//                   bool isActive = index <= 2;
//                   return Expanded(
//                     child: Container(
//                       margin: const EdgeInsets.symmetric(horizontal: 4),
//                       height: 4,
//                       decoration: BoxDecoration(
//                         color: isActive ? const Color(0xFF57C773) : Colors.grey[300],
//                         borderRadius: BorderRadius.circular(20),
//                       ),
//                     ),
//                   );
//                 }),
//               ),

//               SizedBox(height: h * 0.08),

//               const Text(
//                 "How Often Do You Train?",
//                 style: TextStyle(
//                   fontFamily: 'Manrope',
//                   fontWeight: FontWeight.bold,
//                   fontSize: 24,
//                   color: Colors.black,
//                 ),
//               ),
//               const SizedBox(height: 10),
//               Text(
//                 "Select your typical workout days.",
//                 style: TextStyle(
//                   fontFamily: 'Manrope',
//                   fontWeight: FontWeight.w500,
//                   fontSize: 14,
//                   color: Colors.grey[600],
//                 ),
//               ),
//               const SizedBox(height: 30),

//               // Days Row moved more left (no Center widget)
//               SingleChildScrollView(
//                 scrollDirection: Axis.horizontal,
//                 child: SizedBox(
//                   width: screenWidth, // full available width (16 padding each side)
//                   height: 48,
//                   child: Align(
//                     alignment: Alignment.centerLeft, // align row left inside box
//                     child: Row(
//                       mainAxisSize: MainAxisSize.min, // take minimum width needed
//                       children: List.generate(7, (index) {
//                         final isSelected = selectedDays[index];
//                         return Padding(
//                           padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 4),
//                           child: GestureDetector(
//                             onTap: () {
//                               setState(() {
//                                 selectedDays[index] = !selectedDays[index];
//                               });
//                             },
//                             child: Container(
//                               width: 39,
//                               height: 39,
//                               decoration: BoxDecoration(
//                                 color: isSelected ? const Color(0xFF57C773) : Colors.white,
//                                 border: Border.all(
//                                   color: isSelected
//                                       ? const Color(0xFF57C773)
//                                       : const Color(0xFFE5E7EB),
//                                   width: 1,
//                                 ),
//                                 borderRadius: BorderRadius.circular(12),
//                               ),
//                               alignment: Alignment.center,
//                               child: Text(
//                                 dayLabels[index],
//                                 style: TextStyle(
//                                   fontFamily: 'Manrope',
//                                   fontWeight: FontWeight.bold,
//                                   fontSize: 14,
//                                   color: isSelected ? Colors.white : Colors.black,
//                                 ),
//                               ),
//                             ),
//                           ),
//                         );
//                       }),
//                     ),
//                   ),
//                 ),
//               ),

//               const Spacer(),

//               // Continue Button
//               Center(
//                 child: SizedBox(
//                   width: 343,
//                   height: 40,
//                   child: ElevatedButton(
//                     onPressed: selectedDays.contains(true)
//                         ? () => Get.to(() => const WorkoutTypeScreen())
//                         : null,
//                     style: ElevatedButton.styleFrom(
//                       backgroundColor: selectedDays.contains(true)
//                           ? const Color(0xFF57C773)
//                           : Colors.grey,
//                       shape: RoundedRectangleBorder(
//                         borderRadius: BorderRadius.circular(12),
//                       ),
//                       padding: EdgeInsets.zero,
//                     ),
//                     child: const Text(
//                       "Continue",
//                       style: TextStyle(
//                         fontFamily: 'Manrope',
//                         fontWeight: FontWeight.bold,
//                         fontSize: 14,
//                         color: Colors.white,
//                       ),
//                     ),
//                   ),
//                 ),
//               ),
//               const SizedBox(height: 10),

//               // Skip Button
//               Center(
//                 child: SizedBox(
//                   width: 343,
//                   height: 40,
//                   child: OutlinedButton(
//                     onPressed: () => Get.to(() => const WorkoutTypeScreen()),
//                     style: OutlinedButton.styleFrom(
//                       backgroundColor: const Color(0xFFF9FAFB),
//                       side: const BorderSide(
//                         color: Color(0xFFE5E7EB),
//                         width: 1,
//                       ),
//                       shape: RoundedRectangleBorder(
//                         borderRadius: BorderRadius.circular(12),
//                       ),
//                       padding: EdgeInsets.zero,
//                     ),
//                     child: const Text(
//                       "Skip",
//                       style: TextStyle(
//                         fontFamily: 'Manrope',
//                         fontWeight: FontWeight.w500,
//                         fontSize: 14,
//                         color: Colors.black,
//                       ),
//                     ),
//                   ),
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }
