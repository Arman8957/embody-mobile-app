// // templates_list.dart
// import 'package:flutter/gestures.dart';
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:michaelcurranmc/core/common/styles/global_text_style.dart';
// import 'package:michaelcurranmc/core/services/storage_service.dart';
// import 'package:michaelcurranmc/core/utils/constants/colors.dart';
// import 'package:michaelcurranmc/features/profile/UserProfile/screens/subscription.dart';
// import 'package:michaelcurranmc/features/workout/controllers/workout_controller.dart';
// import 'package:michaelcurranmc/features/workout/models/workout_model.dart';
// import 'package:michaelcurranmc/features/workout/screens/create_workout.dart';
// import 'package:michaelcurranmc/features/workout/widgets/body_strengthcard.dart';
// import 'package:michaelcurranmc/features/workout/widgets/card_shimmer.dart';
// import 'package:michaelcurranmc/features/workout/workout_services/workout_service.dart';

// class Tamplateslist extends StatefulWidget {
//   const Tamplateslist({super.key});

//   @override
//   State<Tamplateslist> createState() => _TamplateslistState();
// }

// class _TamplateslistState extends State<Tamplateslist> {
//   final Workoutcontroller workoutController = Get.put(Workoutcontroller());
//   final WorkoutService workoutService = Get.put(WorkoutService());
//   late final ScrollController _scrollController;
//     late final Workout? workout; // <-- NEW
//   final Future<List<String?>> _initFuture = Future.wait([
//     StorageService.userId,
//     StorageService.token,
//   ]);

//   @override
//   void initState() {
//     super.initState();
//     _scrollController = ScrollController();
//     _scrollController.addListener(_onScroll);
//   }

//   @override
//   void dispose() {
//     _scrollController.removeListener(_onScroll);
//     _scrollController.dispose();
//     super.dispose();
//   }

//   void _onScroll() {
//     final maxScroll = _scrollController.position.maxScrollExtent;
//     final currentScroll = _scrollController.position.pixels;

//     // Trigger loading of next page when the user is near the end of the list
//     if (currentScroll >= maxScroll * 0.9 &&
//         !workoutService.isLoading.value &&
//         workoutService.hasMore.value) {
//       workoutService.fetchAllWorkouts();
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return FutureBuilder<List<String?>>(
//       future: _initFuture,
//       builder: (context, snapshot) {
//         if (snapshot.connectionState != ConnectionState.done) {
//           return const Scaffold(
//             backgroundColor: AppColors.primaryBackground,
//             body: Center(
//               child: CircularProgressIndicator(
//                 backgroundColor: AppColors.greenbutton,
//               ),
//             ),
//           );
//         }

//         final values = snapshot.data ?? [];
//         final String? token = values.length > 1 ? values[1] : null;

//         if (token == null || token.isEmpty) {
//           return Scaffold(
//             backgroundColor: AppColors.primaryBackground,
//             body: Center(
//               child: Text(
//                 'Authentication token not found.',
//                 style: getTextStyle(),
//               ),
//             ),
//           );
//         }

//         // Trigger fetch ONCE after token is available and only if the list is empty
//         if (workoutService.workouts.isEmpty &&
//             !workoutService.isLoading.value) {
//           workoutService.fetchAllWorkouts();
//         }

//         return Scaffold(
//           backgroundColor: AppColors.primaryBackground,
//           body: Obx(() {
//             if (workoutService.workouts.isEmpty &&
//                 workoutService.isLoading.value) {
//               return const Padding(
//                 padding: EdgeInsets.all(16.0),
//                 child: CardShimmer(),
//               );
//             }

//             final items = workoutService.workouts;
//             final hasMore = workoutService.hasMore.value;

//             // This is the new, single scrollable widget for the entire screen
//             return ListView.builder(
//               controller: _scrollController,
//               padding: const EdgeInsets.only(top: 16),
//               itemCount: items.length + (hasMore ? 1 : 0),
//               itemBuilder: (context, index) {
//                 // First item is the header
//                 if (index == 0) {
//                   return _buildHeaderRow(
//                     context,
//                     title: "All Templates (${items.length})",
//                   );
//                 }

//                 // Last item is the loading indicator if more data is available
//                 if (index == items.length && hasMore) {
//                   return const Center(
//                     child: Padding(
//                       padding: EdgeInsets.all(16.0),
//                       child: CircularProgressIndicator(
//                         backgroundColor: AppColors.greenbutton,
//                       ),
//                     ),
//                   );
//                 }

//                 // Render the workout cards
//                 final workout = items[index];
//                 return BodyStrengthCard(
//                   workout: workout,
//                   onStartNow: () {
//                     Get.to(() =>  CreateWorkout(prefill: workout,));
//                   },
//                   onAddToPlan: () {
//                     workoutController.showSavePlanDialog(context);
//                   },
//                 );
//               },
//             );
//           }),
//         );
//       },
//     );
//   }

//   // Moved helper widgets inside the state class or to a separate file if needed
//   Widget _buildHeaderRow(BuildContext context, {String? title}) {
//     return Padding(
//       padding: const EdgeInsets.only(left: 16.0, right: 16, top: 16),
//       child: Row(
//         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//         children: [
//           Text(
//             title ?? 'My Templates (0)',
//             style: getTextStyle(
//               fontSize: 20,
//               fontWeight: FontWeight.w600,
//               color: AppColors.textPrimary,
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _buildUpgradeMessage() {
//     return Padding(
//       padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
//       child: RichText(
//         text: TextSpan(
//           style: TextStyle(fontSize: 16, color: AppColors.textSecondary),
//           children: [
//             const TextSpan(text: 'You have 2 more left. '),
//             TextSpan(
//               text: 'Upgrade to premium',
//               style: const TextStyle(
//                 fontSize: 16,
//                 color: Color(0xFFF06A3D),
//                 decoration: TextDecoration.underline,
//               ),
//               recognizer: TapGestureRecognizer()
//                 ..onTap = () => Get.to(() => Subscription()),
//             ),
//             const WidgetSpan(child: SizedBox(width: 4)),
//             const TextSpan(text: 'to create unlimited templates.'),
//           ],
//         ),
//       ),
//     );
//   }
// }




//New one 


// templates_list.dart
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:michaelcurranmc/core/common/styles/global_text_style.dart';
import 'package:michaelcurranmc/core/services/storage_service.dart';
import 'package:michaelcurranmc/core/utils/constants/colors.dart';
import 'package:michaelcurranmc/features/profile/UserProfile/screens/subscription.dart';
import 'package:michaelcurranmc/features/workout/controllers/workout_controller.dart';
import 'package:michaelcurranmc/features/workout/models/workout_model.dart';
import 'package:michaelcurranmc/features/workout/screens/create_workout.dart';
import 'package:michaelcurranmc/features/workout/widgets/body_strengthcard.dart';
import 'package:michaelcurranmc/features/workout/widgets/card_shimmer.dart';
import 'package:michaelcurranmc/features/workout/workout_services/workout_service.dart';

class Tamplateslist extends StatefulWidget {
  const Tamplateslist({super.key});

  @override
  State<Tamplateslist> createState() => _TamplateslistState();
}

class _TamplateslistState extends State<Tamplateslist> {
  // Prefer creating singletons at app start / bindings; here we Get.put once.
  // If you already put these elsewhere (e.g., in an InitialBinding), switch to Get.find.
  final Workoutcontroller workoutController = Get.put(Workoutcontroller());
  final WorkoutService workoutService = Get.put(WorkoutService());

  late final ScrollController _scrollController;
  final Future<List<String?>> _initFuture = Future.wait([
    StorageService.userId,
    StorageService.token,
  ]);

  @override
  void initState() {
    super.initState();
    _scrollController = ScrollController()..addListener(_onScroll);
  }

  @override
  void dispose() {
    _scrollController
      ..removeListener(_onScroll)
      ..dispose();
    super.dispose();
  }

  void _onScroll() {
    if (!_scrollController.hasClients) return;
    final maxScroll = _scrollController.position.maxScrollExtent;
    final currentScroll = _scrollController.position.pixels;

    if (currentScroll >= maxScroll * 0.9 &&
        !workoutService.isLoading.value &&
        workoutService.hasMore.value) {
      workoutService.fetchAllWorkouts();
    }
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<List<String?>>(
      future: _initFuture,
      builder: (context, snapshot) {
        if (snapshot.connectionState != ConnectionState.done) {
          return const Scaffold(
            backgroundColor: AppColors.primaryBackground,
            body: Center(
              child: CircularProgressIndicator(backgroundColor: AppColors.greenbutton),
            ),
          );
        }

        final values = snapshot.data ?? const <String?>[];
        final String? token = values.length > 1 ? values[1] : null;

        if (token == null || token.isEmpty) {
          return Scaffold(
            backgroundColor: AppColors.primaryBackground,
            body: Center(
              child: Text('Authentication token not found.', style: getTextStyle()),
            ),
          );
        }

        // Kick off first page load once token exists
        if (workoutService.workouts.isEmpty && !workoutService.isLoading.value) {
          workoutService.resetPagination();
          workoutService.fetchAllWorkouts();
        }

        return Scaffold(
          backgroundColor: AppColors.primaryBackground,
          body: Obx(() {
            // 👇 Read Rx values INSIDE Obx, so it always rebuilds when they change.
            final items = workoutService.workouts; // RxList<Workout>
            final loading = workoutService.isLoading.value;
            final hasMore = workoutService.hasMore.value;

            if (items.isEmpty && loading) {
              return const Padding(
                padding: EdgeInsets.all(16.0),
                child: CardShimmer(),
              );
            }

            // We have a header row (+1) and an optional loading row (+1)
            final itemCount = items.length + 1 + (hasMore ? 1 : 0);

            return ListView.builder(
              controller: _scrollController,
              padding: const EdgeInsets.only(top: 16),
              itemCount: itemCount,
              itemBuilder: (context, index) {
                // 0 => header
                if (index == 0) {
                  return _buildHeaderRow(
                    context,
                    title: "All Templates (${items.length})",
                  );
                }

                // last row can be pagination loader if hasMore
                final lastIndex = itemCount - 1;
                if (hasMore && index == lastIndex) {
                  return const Center(
                    child: Padding(
                      padding: EdgeInsets.all(16.0),
                      child: CircularProgressIndicator(backgroundColor: AppColors.greenbutton),
                    ),
                  );
                }

                // map builder index to items index
                final itemIndex = index - 1;
                final workout = items[itemIndex];

                return BodyStrengthCard(
                  workout: workout,
                  onStartNow: () {
                    // Important: reuse existing services/controllers in child screens.
                    // In CreateWorkout, switch to Get.find<WorkoutService>() instead of Get.put.
                    Get.to(() => CreateWorkout(prefill: workout));
                  },
                  onAddToPlan: () {
                    workoutController.showSavePlanDialog(context);
                  },
                );
              },
            );
          }),
        );
      },
    );
  }

  Widget _buildHeaderRow(BuildContext context, {String? title}) {
    return Padding(
      padding: const EdgeInsets.only(left: 16.0, right: 16, top: 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title ?? 'My Templates (0)',
            style: getTextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w600,
              color: AppColors.textPrimary,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildUpgradeMessage() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
      child: RichText(
        text: TextSpan(
          style: TextStyle(fontSize: 16, color: AppColors.textSecondary),
          children: [
            const TextSpan(text: 'You have 2 more left. '),
            TextSpan(
              text: 'Upgrade to premium',
              style: const TextStyle(
                fontSize: 16,
                color: Color(0xFFF06A3D),
                decoration: TextDecoration.underline,
              ),
              recognizer: TapGestureRecognizer()..onTap = () => Get.to(() => const Subscription()),
            ),
            const WidgetSpan(child: SizedBox(width: 4)),
            const TextSpan(text: 'to create unlimited templates.'),
          ],
        ),
      ),
    );
  }
}
